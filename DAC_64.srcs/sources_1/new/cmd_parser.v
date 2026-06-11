`timescale 1ns / 1ps

module cmd_parser (
    input  wire        clk,
    input  wire        rst_n,

    input  wire [7:0]  rx_data,
    input  wire        rx_valid,

    output reg  [5:0]  cfg_ch_addr,
    output reg  [1:0]  cfg_wave_type,
    output reg  [31:0] cfg_freq_word,
    output reg  [11:0] cfg_amp_word,
    output reg  [15:0] cfg_phase,
    output reg  [11:0] cfg_bias_word,
    output reg  [9:0]  cfg_duty,
    output reg         cfg_valid,

    output reg         ack_trigger,
    output reg  [7:0]  ack_ch,
    output reg  [1:0]  ack_wave_type,
    output reg         sys_enable
);

    reg [3:0] state;
    reg [7:0] cmd;
    reg [7:0] payload_cnt;
    reg [7:0] buf_rx [0:13]; 
    integer i;

    localparam S_IDLE = 4'd0;
    localparam S_HDR  = 4'd1;
    localparam S_CMD  = 4'd2;
    localparam S_PAY  = 4'd3;
    localparam S_PROC = 4'd4;

    localparam WAVE_SINE   = 2'b01;
    localparam WAVE_DC     = 2'b10;
    localparam WAVE_SQUARE = 2'b11;
    localparam WAVE_CUSTOM = 2'b00;

    // expected payload lengths per command
    function [3:0] expected_len;
        input [7:0] c;
        begin
            case (c)
                8'h01: expected_len = 11;   // 正弦：ch, freq(4), amp(2), phase(2), bias(2)
                8'h02: expected_len = 3;    // 直流：ch + bias(2)
                8'h03: expected_len = 13;   // 方波：ch, freq(4), amp(2), phase(2), bias(2), duty(2)
                8'h00: expected_len = 0;    // 自定义波形
                8'hFE: expected_len = 1;
                default: expected_len = 0;
            endcase
        end
    endfunction

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state <= S_IDLE;
            cmd <= 8'd0;
            payload_cnt <= 8'd0;
            cfg_valid <= 1'b0;
            ack_trigger <= 1'b0;
            sys_enable <= 1'b0;
            for (i = 0; i < 14; i = i + 1) begin
                buf_rx[i] <= 8'd0;
            end
        end else begin
            cfg_valid <= 1'b0;
            ack_trigger <= 1'b0;
            case (state)
                S_IDLE: begin
                    if (rx_valid && rx_data == 8'hAA) state <= S_CMD;
                end
                S_CMD: begin
                    if (rx_valid) begin
                        cmd <= rx_data;
                        payload_cnt <= 8'd0;
                        state <= S_PAY;
                    end
                end
                S_PAY: begin
                    if (rx_valid) begin
                        buf_rx[payload_cnt] <= rx_data;
                        payload_cnt <= payload_cnt + 1'b1;
                        if (payload_cnt + 1 == expected_len(cmd)) state <= S_PROC;
                    end
                end
                S_PROC: begin
                    // process based on cmd
                    case (cmd)
                        8'h01: begin // 正弦波：ch + wave_type + freq + amp + phase + bias
                            cfg_ch_addr <= buf_rx[0][5:0];
                            cfg_wave_type <= WAVE_SINE;
                            cfg_freq_word <= {buf_rx[1], buf_rx[2], buf_rx[3], buf_rx[4]};
                            cfg_amp_word <= {buf_rx[5][3:0], buf_rx[6]};
                            cfg_phase <= {buf_rx[7], buf_rx[8]};
                            cfg_bias_word <= {buf_rx[9][3:0], buf_rx[10]};
                            cfg_duty <= 10'd0;
                            cfg_valid <= 1'b1;
                            ack_ch <= {2'b00, buf_rx[0][5:0]};
                            ack_wave_type <= WAVE_SINE;
                            ack_trigger <= 1'b1;
                        end
                        8'h02: begin // 直流：ch + wave_type + bias
                            cfg_ch_addr <= buf_rx[0][5:0];
                            cfg_wave_type <= WAVE_DC;
                            cfg_freq_word <= 32'd0;
                            cfg_amp_word <= 12'd0;
                            cfg_phase <= 16'd0;
                            cfg_bias_word <= {buf_rx[1][3:0], buf_rx[2]};
                            cfg_duty <= 10'd0;
                            cfg_valid <= 1'b1;
                            ack_ch <= {2'b00, buf_rx[0][5:0]};
                            ack_wave_type <= WAVE_DC;
                            ack_trigger <= 1'b1;
                        end
                        8'h03: begin // 方波：ch + wave_type + freq + amp + phase + bias + duty
                            cfg_ch_addr <= buf_rx[0][5:0];
                            cfg_wave_type <= WAVE_SQUARE;
                            cfg_freq_word <= {buf_rx[1], buf_rx[2], buf_rx[3], buf_rx[4]};
                            cfg_amp_word <= {buf_rx[5][3:0], buf_rx[6]};
                            cfg_phase <= {buf_rx[7], buf_rx[8]};
                            cfg_bias_word <= {buf_rx[9][3:0], buf_rx[10]};
                            cfg_duty <= {buf_rx[11][1:0], buf_rx[12]};
                            cfg_valid <= 1'b1;
                            ack_ch <= {2'b00, buf_rx[0][5:0]};
                            ack_wave_type <= WAVE_SQUARE;
                            ack_trigger <= 1'b1;
                        end
                        8'h00: begin // 自定义波形
                            cfg_valid <= 1'b0;
                            ack_ch <= {2'b00, buf_rx[0][5:0]};
                            ack_wave_type <= WAVE_CUSTOM;
                            ack_trigger <= 1'b1;
                        end
                        8'hFE: begin // SYS_ENABLE
                            sys_enable <= buf_rx[0][0];
                            ack_ch <= 8'hFE;
                            ack_wave_type <= 2'd0;
                            ack_trigger <= 1'b1;
                        end
                        default: begin
                            // unknown cmd: ignore
                        end
                    endcase

                    // clear buffer and go idle
                    payload_cnt <= 8'd0;
                    state <= S_IDLE;
                end
                default: state <= S_IDLE;
            endcase
        end
    end
endmodule
