`timescale 1ns / 1ps

module top_dac_ctrl (
    input  wire       clk,
    input  wire       rst_n,

    input  wire       uart_rx,
    output wire       uart_tx,

    output wire [7:0] dac_sclk,
    output wire [7:0] dac_fs,
    output wire [7:0] dac_din,
    output reg        dac_ldac
);

    reg  [2:0]  channel_idx;
    reg         spi_start;
    wire        spi_busy;
    wire [11:0] wave_data [0:7];
    reg  [63:0] dynamic_ch_bits;
    reg  [63:0] high_rate_ch_bits;
    wire [7:0]  dynamic_ch_mask;
    wire [7:0]  high_rate_ch_mask;
    reg  [7:0]  pending_ch_mask;

    wire [7:0]  rx_data;
    wire        rx_valid;
    wire [5:0]  cfg_ch_addr;
    wire [1:0]  cfg_wave_type;
    wire [31:0] cfg_freq_word;
    wire [11:0] cfg_amp_word;
    wire [15:0] cfg_phase;
    wire [11:0] cfg_bias_word;
    wire [9:0]  cfg_duty;
    wire        cfg_valid;
    wire        ack_trigger;
    wire [7:0]  ack_ch;
    wire [1:0]  ack_wave_type;
    wire        sys_enable;

    reg         sys_enable_d;
    reg         dds_frame_sync;
    wire        sys_enable_rise = sys_enable && !sys_enable_d;

    wire clk_50m;
    wire clk_100m;
    wire clk_200m;
    wire pll_locked;
    wire sys_clk = clk_100m;
    wire pll_sys_rst_n = rst_n & pll_locked;
    reg  [1:0] sys_rst_sync;
    wire sys_rst_n = sys_rst_sync[1];

    clk_wiz_0 u_clk_wiz_0 (
        // Clock out ports
        .clk_out1(clk_50m),
        .clk_out2(clk_100m),
        .clk_out3(clk_200m),
        // Status and control signals
        .resetn(rst_n),
        .locked(pll_locked),
        .clk_in1(clk)
    );

    always @(posedge sys_clk or negedge pll_sys_rst_n) begin
        if (!pll_sys_rst_n)
            sys_rst_sync <= 2'b00;
        else
            sys_rst_sync <= {sys_rst_sync[0], 1'b1};
    end

    uart_rx u_uart_rx (
        .clk(sys_clk), .rst_n(sys_rst_n), .rx_pin(uart_rx),
        .rx_data(rx_data), .rx_valid(rx_valid)
    );

    cmd_parser u_parser (
        .clk(sys_clk), .rst_n(sys_rst_n),
        .rx_data(rx_data), .rx_valid(rx_valid),
        .cfg_ch_addr(cfg_ch_addr), .cfg_wave_type(cfg_wave_type),
        .cfg_freq_word(cfg_freq_word), .cfg_amp_word(cfg_amp_word),
        .cfg_phase(cfg_phase), .cfg_bias_word(cfg_bias_word), .cfg_duty(cfg_duty),
        .cfg_valid(cfg_valid), .ack_trigger(ack_trigger),
        .ack_ch(ack_ch), .ack_wave_type(ack_wave_type), .sys_enable(sys_enable)
    );

    uart_tx u_uart_tx (
        .clk(sys_clk), .rst_n(sys_rst_n),
        .ack_trigger(ack_trigger), .ack_ch(ack_ch), .ack_wave_type(ack_wave_type),
        .tx_pin(uart_tx)
    );

    wire dac_fs_single;

    tlv5610_spi_8x u_spi (
        .clk(sys_clk), .rst_n(sys_rst_n), .start(spi_start),
        .din_0({1'b0, channel_idx, wave_data[0]}),
        .din_1({1'b0, channel_idx, wave_data[1]}),
        .din_2({1'b0, channel_idx, wave_data[2]}),
        .din_3({1'b0, channel_idx, wave_data[3]}),
        .din_4({1'b0, channel_idx, wave_data[4]}),
        .din_5({1'b0, channel_idx, wave_data[5]}),
        .din_6({1'b0, channel_idx, wave_data[6]}),
        .din_7({1'b0, channel_idx, wave_data[7]}),
        .busy(spi_busy), .sclk_out(dac_sclk), .fs(dac_fs_single), .dout(dac_din)
    );

    assign dac_fs = {8{dac_fs_single}};

    genvar i;
    generate
        for (i = 0; i < 8; i = i + 1) begin : DDS_CHIPS
            dds_multi_channel_12bit #(
                .CH_OFFSET(i * 8)
            ) u_dds (
                .clk(sys_clk), .rst_n(sys_rst_n),
                .cfg_ch_addr(cfg_ch_addr), .cfg_wave_type(cfg_wave_type),
                .cfg_freq_word(cfg_freq_word), .cfg_amp_word(cfg_amp_word),
                .cfg_phase(cfg_phase), .cfg_bias_word(cfg_bias_word), .cfg_duty(cfg_duty),
                .cfg_valid(cfg_valid), .sys_enable(sys_enable),
                .frame_sync(dds_frame_sync), .ch_sel(channel_idx),
                .phase_comp_cycles(phase_comp_cycles),
                .wave_out(wave_data[i])
            );
        end
    endgenerate

    genvar m;
    generate
        for (m = 0; m < 8; m = m + 1) begin : DYNAMIC_MASK
            assign dynamic_ch_mask[m] = dynamic_ch_bits[m]      | dynamic_ch_bits[m + 8]  |
                                        dynamic_ch_bits[m + 16] | dynamic_ch_bits[m + 24] |
                                        dynamic_ch_bits[m + 32] | dynamic_ch_bits[m + 40] |
                                        dynamic_ch_bits[m + 48] | dynamic_ch_bits[m + 56];
            assign high_rate_ch_mask[m] = high_rate_ch_bits[m]      | high_rate_ch_bits[m + 8]  |
                                          high_rate_ch_bits[m + 16] | high_rate_ch_bits[m + 24] |
                                          high_rate_ch_bits[m + 32] | high_rate_ch_bits[m + 40] |
                                          high_rate_ch_bits[m + 48] | high_rate_ch_bits[m + 56];
        end
    endgenerate

    localparam S_IDLE      = 3'd0;
    localparam S_WAIT_ROM  = 3'd1;
    localparam S_START_SPI = 3'd2;
    localparam S_WAIT_BUSY = 3'd3;
    localparam S_SPI_DONE  = 3'd4;
    localparam S_LDAC      = 3'd5;
    localparam S_LDAC_HOLD = 3'd6;

    localparam FRAME_IDLE_TICKS = 16'd0;
    localparam DDS_ROM_WAIT_CYCLES = 3'd0;
    localparam WAVE_DC = 2'b10;
    localparam [7:0] FAST_UPDATE_MASK = 8'b0000_0011;
    localparam [31:0] HIGH_RATE_FCW_THRESHOLD = 32'd858993; // about 20 kHz at 100 MHz DDS clk

    reg [2:0]  state;
    reg [2:0]  rom_wait_cnt;
    reg [15:0] update_timer;
    reg        zero_update_req;
    reg [3:0]  low_rate_refresh_div;
    wire [7:0] fast_dynamic_ch_mask = dynamic_ch_mask & FAST_UPDATE_MASK;
    wire [7:0] fast_high_rate_ch_mask = high_rate_ch_mask & FAST_UPDATE_MASK;
    wire       high_rate_active = (fast_high_rate_ch_mask != 8'd0);
    wire       low_rate_refresh = (low_rate_refresh_div == 4'hF);
    wire [7:0] low_rate_ch_mask = fast_dynamic_ch_mask & ~fast_high_rate_ch_mask;
    wire [7:0] run_ch_mask = high_rate_active ?
                              (fast_high_rate_ch_mask | (low_rate_refresh ? low_rate_ch_mask : 8'd0)) :
                              fast_dynamic_ch_mask;
    wire [7:0] update_ch_mask = zero_update_req ? 8'hFF : (run_ch_mask | pending_ch_mask);
    wire [15:0] phase_comp_cycles;

    localparam [15:0] ACTIVE_CH_WRITE_CYCLES = 16'd39;
    localparam [15:0] LAST_CH_TO_LDAC_CYCLES = 16'd37;

    function [2:0] first_active_ch;
        input [7:0] mask;
        integer j;
        reg found;
        begin
            first_active_ch = 3'd0;
            found = 1'b0;
            for (j = 0; j < 8; j = j + 1) begin
                if (!found && mask[j]) begin
                    first_active_ch = j;
                    found = 1'b1;
                end
            end
        end
    endfunction

    function has_next_active_ch;
        input [7:0] mask;
        input [2:0] cur;
        integer j;
        begin
            has_next_active_ch = 1'b0;
            for (j = 0; j < 8; j = j + 1) begin
                if ((j > cur) && mask[j]) begin
                    has_next_active_ch = 1'b1;
                end
            end
        end
    endfunction

    function [2:0] next_active_ch;
        input [7:0] mask;
        input [2:0] cur;
        integer j;
        reg found;
        begin
            next_active_ch = cur;
            found = 1'b0;
            for (j = 0; j < 8; j = j + 1) begin
                if (!found && (j > cur) && mask[j]) begin
                    next_active_ch = j;
                    found = 1'b1;
                end
            end
        end
    endfunction

    function [3:0] active_ch_after_count;
        input [7:0] mask;
        input [2:0] cur;
        integer j;
        begin
            active_ch_after_count = 4'd0;
            for (j = 0; j < 8; j = j + 1) begin
                if ((j > cur) && mask[j]) begin
                    active_ch_after_count = active_ch_after_count + 1'b1;
                end
            end
        end
    endfunction

    assign phase_comp_cycles = LAST_CH_TO_LDAC_CYCLES +
                               active_ch_after_count(update_ch_mask, channel_idx) * ACTIVE_CH_WRITE_CYCLES;

    always @(posedge sys_clk or negedge sys_rst_n) begin
        if (!sys_rst_n) begin
            state          <= S_IDLE;
            channel_idx    <= 3'd0;
            spi_start      <= 1'b0;
            dac_ldac       <= 1'b1;
            dynamic_ch_bits <= 64'd0;
            high_rate_ch_bits <= 64'd0;
            pending_ch_mask <= 8'd0;
            low_rate_refresh_div <= 4'd0;
            rom_wait_cnt   <= 3'd0;
            update_timer   <= FRAME_IDLE_TICKS; // trigger immediate frame after reset
            sys_enable_d   <= 1'b0;
            dds_frame_sync <= 1'b0;
            zero_update_req <= 1'b1;
        end else begin
            sys_enable_d   <= sys_enable;
            dds_frame_sync <= 1'b0;

            if (cfg_valid) begin
                pending_ch_mask[cfg_ch_addr[2:0]] <= 1'b1;
                dynamic_ch_bits[cfg_ch_addr] <= (cfg_wave_type != WAVE_DC);
                high_rate_ch_bits[cfg_ch_addr] <= (cfg_wave_type != WAVE_DC) &&
                                                  (cfg_freq_word >= HIGH_RATE_FCW_THRESHOLD);
            end

            // immediate LDAC pulse on sys_enable falling
            if (!sys_enable && sys_enable_d) begin
                zero_update_req <= 1'b1;
            end

            if (!sys_enable && !zero_update_req) begin
                state        <= S_IDLE;
                channel_idx  <= 3'd0;
                spi_start    <= 1'b0;
                dac_ldac     <= 1'b1; // keep ldac control to pulse logic
                rom_wait_cnt <= 3'd0;
                update_timer <= 16'd0;
            end else begin
                case (state)
                    S_IDLE: begin
                        spi_start <= 1'b0;
                        dac_ldac  <= 1'b1;
                        if ((sys_enable_rise || update_timer == FRAME_IDLE_TICKS) && update_ch_mask != 8'd0) begin
                            update_timer   <= 16'd0;
                            channel_idx    <= first_active_ch(update_ch_mask);
                            rom_wait_cnt   <= DDS_ROM_WAIT_CYCLES;
                            dds_frame_sync <= 1'b1;
                            state          <= S_WAIT_ROM;
                        end else begin
                            update_timer <= update_timer + 1'b1;
                        end
                    end

                    S_WAIT_ROM: begin
                        if (rom_wait_cnt == 3'd0) begin
                            state <= S_START_SPI;
                        end else begin
                            rom_wait_cnt <= rom_wait_cnt - 1'b1;
                        end
                    end

                    S_START_SPI: begin
                        spi_start <= 1'b1;
                        state     <= S_WAIT_BUSY;
                    end

                    S_WAIT_BUSY: begin
                        spi_start <= 1'b0;
                        if (spi_busy) state <= S_SPI_DONE;
                    end

                    S_SPI_DONE: begin
                        if (!spi_busy) begin
                            if (has_next_active_ch(update_ch_mask, channel_idx)) begin
                                channel_idx <= next_active_ch(update_ch_mask, channel_idx);
                                rom_wait_cnt <= DDS_ROM_WAIT_CYCLES;
                                state       <= S_WAIT_ROM;
                            end else begin
                                state <= S_LDAC;
                            end
                        end
                    end

                    S_LDAC: begin
                        dac_ldac <= 1'b0;
                        state    <= S_LDAC_HOLD;
                    end

                    S_LDAC_HOLD: begin
                        dac_ldac <= 1'b1;
                        state    <= S_IDLE;
                        pending_ch_mask <= pending_ch_mask & ~update_ch_mask;
                        if (high_rate_active)
                            low_rate_refresh_div <= low_rate_refresh_div + 1'b1;
                        else
                            low_rate_refresh_div <= 4'd0;
                        if(zero_update_req) zero_update_req <= 1'b0;
                    end

                    default: begin
                        state <= S_IDLE;
                    end
                endcase
            end
        end
    end
endmodule
