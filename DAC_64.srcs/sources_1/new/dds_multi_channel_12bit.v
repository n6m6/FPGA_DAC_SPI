`timescale 1ns / 1ps

module dds_multi_channel_12bit #(
    parameter CH_OFFSET = 6'd0
)(
    input  wire        clk,
    input  wire        rst_n,

    // 配置接口（与 cmd_parser 匹配）
    input  wire [5:0]  cfg_ch_addr,
    input  wire [1:0]  cfg_wave_type,
    input  wire [31:0] cfg_freq_word,
    input  wire [11:0] cfg_amp_word,
    input  wire [15:0] cfg_phase,
    input  wire [11:0] cfg_bias_word,
    input  wire [9:0]  cfg_duty,
    input  wire        cfg_valid,

    input  wire        sys_enable,
    input  wire        frame_sync,

    // 读出接口（SPI调度器轮询）
    input  wire [2:0]  ch_sel,
    input  wire [15:0] phase_comp_cycles,
    output reg  [11:0] wave_out
);

    integer i;

    // ===============================
    // 通道参数寄存器
    // ===============================

    reg [1:0]  reg_type  [0:7];
    reg [31:0] reg_fcw   [0:7];
    reg [11:0] reg_amp   [0:7];
    reg [15:0] reg_phase [0:7];
    reg [11:0] reg_bias [0:7];
    reg [9:0]  reg_duty [0:7];

    // DDS 相位累加器
    reg [31:0] phase_acc [0:7];

    // ===============================
    // 参数更新
    // ===============================

    reg [2:0] cfg_local_ch;

    always @(posedge clk or negedge rst_n) begin
        if(!rst_n) begin
            for(i=0;i<8;i=i+1) begin
                reg_type[i]  <= 2'd0;
                reg_fcw[i]   <= 32'd0;
                reg_amp[i]   <= 12'd0;
                reg_phase[i] <= 16'd0;
                reg_bias[i]  <= 12'd0;
                reg_duty[i]  <= 10'd512;
                phase_acc[i] <= 32'd0;
            end
        end
        else begin
            // 更新参数
            if(cfg_valid &&cfg_ch_addr >= CH_OFFSET &&
               cfg_ch_addr < CH_OFFSET + 8) begin

                cfg_local_ch = cfg_ch_addr - CH_OFFSET;

                reg_type[cfg_local_ch]  <= cfg_wave_type;
                reg_fcw[cfg_local_ch]   <= cfg_freq_word;
                reg_amp[cfg_local_ch]   <= cfg_amp_word;
                reg_phase[cfg_local_ch] <= cfg_phase;
                reg_bias[cfg_local_ch]  <= cfg_bias_word;
                reg_duty[cfg_local_ch]  <= cfg_duty;

                // frame_sync 时同步加载初始相位
                if(frame_sync)
                    phase_acc[cfg_local_ch] <= {cfg_phase,16'd0};
            end
            // DDS运行
            if(sys_enable) begin
                for(i=0;i<8;i=i+1) begin
                    phase_acc[i] <= phase_acc[i] + reg_fcw[i];
                end
            end
            else begin
                for(i=0;i<8;i=i+1) begin
                    phase_acc[i] <= {reg_phase[i],16'd0};
                end
            end
        end
    end

    // ===============================
    // 当前通道参数
    // ===============================

    wire [31:0] current_fcw = reg_fcw[ch_sel];

    wire [47:0] phase_comp_step = current_fcw * phase_comp_cycles;

    wire [31:0] current_phase = phase_acc[ch_sel] + phase_comp_step[31:0];

    wire [1:0] current_type = reg_type[ch_sel];

    wire [11:0] current_amp = reg_amp[ch_sel];

    wire [9:0] current_duty = reg_duty[ch_sel];

    wire [11:0] bias_code = reg_bias[ch_sel];

    // ===============================
    // 正弦ROM
    // 1024点，输出范围：
    // 0 ～ 4095
    // 中点：2048
    // ===============================

    wire [9:0] rom_addr = current_phase[31:22];

    wire [11:0] sine_rom_data;

    sine_rom_12bit u_sine_rom (
        .clka  (clk),
        .addra (rom_addr),
        .douta (sine_rom_data)
    );

    // ===============================
    // 波形生成
    // raw_wave:
    // -2048 ～ +2047
    // ===============================

    reg signed [12:0] raw_wave;

    always @(*) begin

        case(current_type)
            // -----------------------
            // 正弦
            // -----------------------
            2'b01: raw_wave = $signed({1'b0,sine_rom_data}) - 13'sd2048;
            // -----------------------
            // 直流
            // -----------------------
            2'b10: raw_wave = 13'sd0;
            // -----------------------
            // 方波
            // -----------------------
            2'b11: begin
                if(current_phase[31:22] < current_duty)
                    raw_wave = 13'sd2047;
                else
                    raw_wave = -13'sd2048;
            end
            default: raw_wave = 13'sd0;
        endcase
    end

    // ===============================
    // 幅值缩放
    //
    // amp=4095：
    // 输出完整幅值
    // ===============================

    wire signed [25:0] mult_res;

    assign mult_res = raw_wave * $signed({1'b0,current_amp});

    wire signed [13:0] scaled_wave;

    assign scaled_wave = mult_res >>> 11;

    // ===============================
    // 加入偏置
    // ===============================

    wire signed [14:0] dac_sum;

    assign dac_sum = $signed({1'b0,bias_code}) + scaled_wave;

    // ===============================
    // 输出限幅
    // ===============================

    reg [11:0] wave_next;

    always @(*) begin
        if (dac_sum < 0)
            wave_next = 12'd0;
        else if (dac_sum > 15'sd4095)
            wave_next = 12'd4095;
        else
            wave_next = dac_sum[11:0];
    end

    // ===============================
    // 输出寄存
    // ===============================

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) wave_out <= 12'h800;
        else if (!sys_enable) wave_out <= 12'h800;
        else wave_out <= wave_next;
    end
endmodule
