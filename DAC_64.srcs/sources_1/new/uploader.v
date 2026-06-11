`timescale 1ns / 1ps

// UART uploader: listens for 0xAA 0xF0 header, then reads length (2 bytes),
// then reads length samples, each sample as 2 bytes (MSB then LSB), and
// writes them sequentially to BRAM via write signals.
module uploader (
    input  wire       clk,
    input  wire       rst_n,
    input  wire [7:0] rx_data,
    input  wire       rx_valid,

    output reg        bram_we,
    output reg [9:0]  bram_addr,
    output reg [11:0] bram_din,
    output reg [5:0]  bram_channel,

    output reg        upload_done,
    output reg        use_custom,
    output reg        upload_busy,

    // external resample trigger & period (from cmd_parser)
    input  wire [31:0] resample_period_us_in,
    input  wire        resample_start_in,
    input  wire [5:0]  resample_ch_in
);

    reg [3:0]  state;
    reg [5:0]  target_ch;
    // point storage
    localparam MAX_POINTS = 1024;
    reg [31:0] point_time [0:MAX_POINTS-1]; // microseconds
    reg signed [31:0] point_volt [0:MAX_POINTS-1]; // millivolts (signed)
    reg [15:0] points_stored;
    // resampler pointers
    reg [10:0] res_idx;
    reg [15:0] seg_idx;
    reg [31:0] period_us;
    reg resampling;
    // temporary arithmetic registers (declare at module scope)
    reg [47:0] tmp_t;
    reg [31:0] t_us;
    reg [31:0] t0;
    reg [31:0] t1;
    reg signed [31:0] v0;
    reg signed [31:0] v1;
    reg signed [63:0] tmp_vmul;
    reg signed [31:0] v_interp;
    reg [31:0] scaled;

    // parsing temporaries (moved to module scope)
    integer ci;
    integer k;
    integer comma_idx;
    reg found;

    reg [31:0] t_int;
    reg [31:0] t_frac;
    reg [31:0] t_scale;
    reg t_in_frac;
    reg [7:0] tunit;

    reg [31:0] v_int;
    reg [31:0] v_frac;
    reg [31:0] v_scale;
    reg v_in_frac;
    reg [7:0] vunit;
    reg vneg;

    reg [63:0] t_val_scaled;
    reg [63:0] t_num;
    reg [63:0] t_den;
    reg [127:0] t_tmp64;
    reg [63:0] t_denom64;
    reg [63:0] t_us_tmp;
    reg [31:0] t_us_val;

    reg [63:0] v_val_scaled;
    reg [63:0] v_num;
    reg [63:0] v_den;
    reg [127:0] v_tmp64;
    reg [63:0] v_denom64;
    reg signed [63:0] v_mv_tmp;
    reg signed [31:0] v_mv_signed;

    // temporary mapping regs used during resample
    reg signed [31:0] tmp_map_signed;
    reg [31:0] tmp_map;

    localparam S_IDLE      = 4'd0;
    localparam S_GOT_AA    = 4'd1;
    localparam S_GOT_CMD   = 4'd2;
    localparam S_GOT_CH    = 4'd3;
    localparam S_ASCII     = 4'd4; // receive ASCII lines until end command
    localparam S_RESAMPLE  = 4'd5;
    localparam S_DONE      = 4'd6;
    localparam S_MULTI_COUNT = 4'd7;
    localparam S_MULTI_LIST  = 4'd8;

    // line buffer for ASCII parsing
    reg [7:0] line_buf [0:63];
    reg [6:0] line_len;
    reg [7:0] prev_byte;
    reg line_ready;
    // multi-channel upload support
    reg        multi_mode;
    reg [5:0]  multi_list [0:63];
    reg [6:0]  multi_loaded_count;
    reg [6:0]  multi_done_count;
    reg [6:0]  multi_idx;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state <= S_IDLE;
            bram_we <= 1'b0;
            bram_addr <= 10'd0;
            bram_din <= 12'd0;
            target_ch <= 6'd0;
            bram_channel <= 6'd0;
            upload_done <= 1'b0;
            use_custom <= 1'b0;
            upload_busy <= 1'b0;
            multi_mode <= 1'b0;
            multi_loaded_count <= 7'd0;
            multi_done_count <= 7'd0;
            multi_idx <= 7'd0;
            points_stored <= 16'd0;
            resampling <= 1'b0;
            res_idx <= 11'd0;
            seg_idx <= 16'd0;
        end else begin
            bram_we <= 1'b0; // default
            upload_done <= 1'b0;
            case (state)
                S_IDLE: begin
                    line_len <= 7'd0;
                    prev_byte <= 8'd0;
                    if (rx_valid && rx_data == 8'hAA) state <= S_GOT_AA;
                        // external resample trigger: start resampling stored points for channel
                        else if (resample_start_in) begin
                            target_ch <= resample_ch_in;
                            bram_channel <= resample_ch_in;
                            period_us <= resample_period_us_in;
                            use_custom <= 1'b1;
                            upload_busy <= 1'b1;
                            state <= S_RESAMPLE;
                        end
                end
                S_GOT_AA: begin
                    if (rx_valid) begin
                        if (rx_data == 8'hF1) state <= S_GOT_CMD;
                        else if (rx_data == 8'hF3) state <= S_MULTI_COUNT; // multi-channel upload start
                        else state <= S_IDLE;
                    end
                end
                // read number of channels in multi upload
                S_MULTI_COUNT: begin
                    if (rx_valid) begin
                        multi_loaded_count <= rx_data; // number of channels to follow
                        multi_idx <= 7'd0;
                        multi_done_count <= 7'd0;
                        multi_mode <= 1'b1;
                        if (rx_data == 0) begin
                            // nothing to do
                            multi_mode <= 1'b0;
                            state <= S_IDLE;
                        end else begin
                            state <= S_MULTI_LIST;
                        end
                    end
                end
                // read channel list bytes
                S_MULTI_LIST: begin
                    if (rx_valid) begin
                        multi_list[multi_idx] <= rx_data[5:0];
                        multi_idx <= multi_idx + 1'b1;
                        if (multi_idx + 1 >= multi_loaded_count) begin
                            state <= S_IDLE; // wait for per-channel subframes (0xF1/0xF2)
                        end
                    end
                end
                // 读通道号
                S_GOT_CMD: begin
                    if (rx_valid) begin
                        target_ch <= rx_data[5:0];
                        // if in multi_mode, ensure this channel was declared in list
                        if (multi_mode) begin
                            found = 1'b0;
                            for (ci = 0; ci < multi_loaded_count; ci = ci + 1) begin
                                if (multi_list[ci] == rx_data[5:0]) begin found = 1'b1; end
                            end
                            if (!found) begin
                                // invalid channel for this multi-upload, ignore
                                state <= S_IDLE;
                            end else begin
                                points_stored <= 16'd0;
                                bram_channel <= rx_data[5:0];
                                use_custom <= 1'b1;
                                upload_busy <= 1'b1;
                                state <= S_ASCII;
                            end
                        end else begin
                            points_stored <= 16'd0;
                            bram_channel <= rx_data[5:0];
                            use_custom <= 1'b1;
                            upload_busy <= 1'b1;
                            state <= S_ASCII;
                        end
                    end
                end
                // 收 ASCII 行，直到收到 0xAA 0xF2 CH 结束帧
                S_ASCII: begin
                    if (rx_valid) begin
                        // detect end frame sequence
                        if (prev_byte == 8'hAA && rx_data == 8'hF2) begin
                            // wait for channel byte next (consume it)
                            state <= S_DONE;
                        end else begin
                            prev_byte <= rx_data;
                            // accumulate line until LF or CR
                            if (rx_data == 8'd10 || rx_data == 8'd13) begin
                                // mark line ready for parsing in separate block
                                if (line_len > 0) begin
                                    line_ready <= 1'b1;
                                end
                            end else begin
                                if (line_len < 64) begin
                                    line_buf[line_len] <= rx_data;
                                    line_len <= line_len + 1'b1;
                                end
                            end
                        end
                    end
                end
                S_RESAMPLE: begin
                    // resample loop: for res_idx from 0..1023 compute t = res_idx * period / 1024
                    if (!resampling) begin
                        resampling <= 1'b1;
                        res_idx <= 11'd0;
                        seg_idx <= 16'd0;
                    end else begin
                        if (res_idx < 11'd1024) begin
                            // compute target time
                            // t = (period_us * res_idx) / 1024
                            tmp_t = period_us * res_idx;
                            t_us = tmp_t >> 10;

                            // advance seg_idx if needed (one step per clock)
                            if ((seg_idx + 1) < points_stored && point_time[seg_idx + 1] <= t_us) begin
                                seg_idx <= seg_idx + 1;
                            end else begin
                                // compute linear interpolation
                                t0 = point_time[seg_idx];
                                t1 = (seg_idx + 1 < points_stored) ? point_time[seg_idx+1] : point_time[seg_idx];
                                v0 = point_volt[seg_idx];
                                v1 = (seg_idx + 1 < points_stored) ? point_volt[seg_idx+1] : point_volt[seg_idx];
                                if (t1 == t0) v_interp = v0;
                                else begin
                                    tmp_vmul = (v1 - v0) * $signed(t_us - t0);
                                    v_interp = v0 + tmp_vmul / $signed(t1 - t0);
                                end

                                // map millivolt (signed) in range -10000..+10000 mV to 12-bit unsigned 0..4095
                                // and invert so that DAC 0 -> +10V, DAC 4095 -> -10V
                                // formula: dac = ((-v_interp + 10000) * 4095) / 20000
                                tmp_map_signed = -v_interp + 10000;
                                if (tmp_map_signed < 0) tmp_map = 0;
                                else if (tmp_map_signed > 20000) tmp_map = 20000;
                                else tmp_map = tmp_map_signed[31:0];
                                scaled = (tmp_map * 4095) / 20000;
                                if (scaled > 4095) scaled = 4095;

                                bram_din <= scaled[11:0];
                                bram_we <= 1'b1;
                                bram_addr <= res_idx[9:0];
                                bram_channel <= target_ch;

                                res_idx <= res_idx + 1'b1;
                            end
                        end else begin
                            // done for this channel
                            resampling <= 1'b0;
                            upload_done <= 1'b1;
                            // if multi_mode, keep busy until all channels are done
                            if (multi_mode) begin
                                multi_done_count <= multi_done_count + 1'b1;
                                if ((multi_done_count + 1) >= multi_loaded_count) begin
                                    upload_busy <= 1'b0;
                                    multi_mode <= 1'b0;
                                end else begin
                                    upload_busy <= 1'b1;
                                end
                            end else begin
                                upload_busy <= 1'b0;
                            end
                            state <= S_DONE;
                        end
                    end
                end
                S_DONE: begin
                    // finalize; if multi_mode not completed, stay ready for next channel
                    if (multi_mode) begin
                        // remain in idle to accept next channel subframe
                        state <= S_IDLE;
                        use_custom <= 1'b1;
                    end else begin
                        state <= S_IDLE;
                        use_custom <= 1'b1;
                    end
                end
                default: state <= S_IDLE;
            endcase
        end
    end
    // separate parser: process completed ASCII lines to extract time/volt pairs
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            line_ready <= 1'b0;
        end else begin
            if (line_ready) begin
                // find comma (fixed bound loop to satisfy synthesis)
                comma_idx = -1;
                for (ci = 0; ci < 64; ci = ci + 1) begin
                    if ((ci < line_len) && (comma_idx == -1) && (line_buf[ci] == 8'd44)) begin
                        comma_idx = ci;
                    end
                end
                if (comma_idx != -1 && points_stored < MAX_POINTS) begin
                    // parse time token [0..comma_idx-1], support decimal fraction
                    t_int = 0;
                    t_frac = 0;
                    t_scale = 1;
                    t_in_frac = 1'b0;
                    tunit = 8'd0;
                    for (k = 0; k < 64; k = k + 1) begin
                        if (k < comma_idx) begin
                            if (line_buf[k] == 8'd46) begin // '.'
                                t_in_frac = 1'b1;
                            end else if (line_buf[k] >= 8'd48 && line_buf[k] <= 8'd57) begin
                                if (!t_in_frac) begin
                                    t_int = t_int * 10 + (line_buf[k] - 8'd48);
                                end else begin
                                    // limit fraction length to avoid overflow
                                    if (t_scale < 1000000) begin
                                        t_frac = t_frac * 10 + (line_buf[k] - 8'd48);
                                        t_scale = t_scale * 10;
                                    end
                                end
                            end else begin
                                tunit = line_buf[k];
                            end
                        end
                    end

                    // parse volt token [comma_idx+1 .. line_len-1], support decimal and sign
                    v_int = 0;
                    v_frac = 0;
                    v_scale = 1;
                    v_in_frac = 1'b0;
                    vunit = 8'd0;
                    vneg = 1'b0;
                    for (k = 0; k < 64; k = k + 1) begin
                        if ((k >= (comma_idx + 1)) && (k < line_len)) begin
                            if (line_buf[k] == 8'd45) begin
                                vneg = 1'b1;
                            end else if (line_buf[k] == 8'd46) begin // '.'
                                v_in_frac = 1'b1;
                            end else if (line_buf[k] >= 8'd48 && line_buf[k] <= 8'd57) begin
                                if (!v_in_frac) begin
                                    v_int = v_int * 10 + (line_buf[k] - 8'd48);
                                end else begin
                                    if (v_scale < 1000000) begin
                                        v_frac = v_frac * 10 + (line_buf[k] - 8'd48);
                                        v_scale = v_scale * 10;
                                    end
                                end
                            end else begin
                                vunit = line_buf[k];
                            end
                        end
                    end

                    // convert time to microseconds, taking fraction into account
                    t_val_scaled = (t_int * t_scale) + t_frac; // value * scale
                    // choose unit multiplier numerator/denominator
                    if (tunit == 8'h6E) begin // 'n' ns -> us : divide by 1000
                        t_num = 1; t_den = 1000;
                    end else if (tunit == 8'h75) begin // 'u' us
                        t_num = 1; t_den = 1;
                    end else if (tunit == 8'h6D) begin // 'm' ms -> us
                        t_num = 1000; t_den = 1;
                    end else if (tunit == 8'h73) begin // 's' s -> us
                        t_num = 1000000; t_den = 1;
                    end else begin
                        // default seconds
                        t_num = 1000000; t_den = 1;
                    end
                    // t_us = (t_val_scaled * t_num) / (t_scale * t_den)
                    t_tmp64 = t_val_scaled * t_num;
                    t_denom64 = t_scale * t_den;
                    t_us_tmp = t_tmp64 / t_denom64;
                    t_us_val = t_us_tmp[31:0];

                    // convert volt (with fraction) to millivolts (signed)
                    v_val_scaled = (v_int * v_scale) + v_frac; // value * scale
                    // unit multiplier
                    if (vunit == 8'h56 || vunit == 8'h76) begin // 'V' or 'v'
                        v_num = 1000; v_den = 1; // V -> mV
                    end else if (vunit == 8'h6D) begin // 'm'
                        v_num = 1; v_den = 1; // mV
                    end else if (vunit == 8'h75) begin // 'u'
                        v_num = 1; v_den = 1000; // uV -> mV
                    end else begin
                        // default volt assumed V
                        v_num = 1000; v_den = 1;
                    end
                    v_tmp64 = v_val_scaled * v_num;
                    v_denom64 = v_scale * v_den;
                    v_mv_tmp = v_tmp64 / v_denom64;
                    v_mv_signed = v_mv_tmp[31:0];
                    if (vneg) v_mv_signed = -v_mv_signed;

                    point_time[points_stored] <= t_us_val;
                    point_volt[points_stored] <= v_mv_signed;
                    points_stored <= points_stored + 1'b1;
                end

                // clear ready and reset line buffer length
                line_ready <= 1'b0;
                line_len <= 7'd0;
            end
        end
    end

endmodule
