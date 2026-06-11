`timescale 1ns/1ps

module tb_dds;
    reg clk;
    reg rst_n;

    // cfg signals
    reg [5:0] cfg_ch_addr;
    reg [1:0] cfg_wave_type;
    reg [31:0] cfg_freq_word;
    reg [11:0] cfg_amp_word;
    reg [15:0] cfg_phase;
    reg [11:0] cfg_bias_word;
    reg [9:0] cfg_duty;
    reg cfg_valid;
    reg sys_enable;
    reg frame_sync;
    reg [15:0] phase_comp_cycles;

    reg [2:0] ch_sel;
    wire [11:0] wave_out;

    // Instantiate DUT
    dds_multi_channel_12bit #(.CH_OFFSET(0)) dut (
        .clk(clk), .rst_n(rst_n),
        .cfg_ch_addr(cfg_ch_addr), .cfg_wave_type(cfg_wave_type),
        .cfg_freq_word(cfg_freq_word), .cfg_amp_word(cfg_amp_word),
        .cfg_phase(cfg_phase), .cfg_bias_word(cfg_bias_word), .cfg_duty(cfg_duty),
        .cfg_valid(cfg_valid), .sys_enable(sys_enable), .frame_sync(frame_sync),
        .ch_sel(ch_sel), .phase_comp_cycles(phase_comp_cycles), .wave_out(wave_out)
    );

    initial begin
        clk = 0; rst_n = 0;
        cfg_ch_addr = 0; cfg_wave_type = 0; cfg_freq_word = 0; cfg_amp_word = 12'h800;
        cfg_phase = 16'd0; cfg_bias_word = 12'h800; cfg_duty = 10'd512; cfg_valid = 0;
        sys_enable = 0; frame_sync = 0; ch_sel = 0;
        phase_comp_cycles = 16'd0;

        #100;
        rst_n = 1;

        // Write channel 0: sine
        #20;
        cfg_ch_addr = 6'd0; cfg_wave_type = 2'd0; cfg_freq_word = 32'd100; cfg_amp_word = 12'h800; cfg_valid = 1;
        #10; cfg_valid = 0;

        // Write channel 1: DC
        #50;
        cfg_ch_addr = 6'd1; cfg_wave_type = 2'd1; cfg_freq_word = 32'd0; cfg_amp_word = 12'h600; cfg_valid = 1;
        #10; cfg_valid = 0;

        // Write channel 2: square
        #50;
        cfg_ch_addr = 6'd2; cfg_wave_type = 2'd2; cfg_freq_word = 32'd200; cfg_amp_word = 12'h800; cfg_valid = 1;
        #10; cfg_valid = 0;

        // Enable system
        #50; sys_enable = 1;

        // Pulse frame_sync to latch phases
        #100; frame_sync = 1; #10; frame_sync = 0;

        // Sample outputs for channels 0-2
        repeat (3) begin
            ch_sel = ch_sel; #20; // delay for wave_out update
            $display("Time=%0t ch=%0d wave_out=0x%03h", $time, ch_sel, wave_out);
            ch_sel = ch_sel + 1;
        end

        // Run a bit more
        // Write a simple custom waveform to channel 3
        #100;
        // start custom write
        cfg_ch_addr = 6'd3; cfg_wave_type = 2'd3; cfg_freq_word = 32'd0; cfg_amp_word = 12'd0; cfg_valid = 1; #10; cfg_valid = 0;
        // three sample points (time_us, voltage_mV)
        #20; cfg_ch_addr = 6'd3; cfg_wave_type = 2'd3; cfg_freq_word = 32'd10; cfg_amp_word = 12'd1000; cfg_valid = 1; #10; cfg_valid = 0;
        #20; cfg_ch_addr = 6'd3; cfg_wave_type = 2'd3; cfg_freq_word = 32'd20; cfg_amp_word = 12'd2000; cfg_valid = 1; #10; cfg_valid = 0;
        #20; cfg_ch_addr = 6'd3; cfg_wave_type = 2'd3; cfg_freq_word = 32'd30; cfg_amp_word = 12'd3000; cfg_valid = 1; #10; cfg_valid = 0;
        // end custom write
        #20; cfg_ch_addr = 6'd3; cfg_wave_type = 2'd3; cfg_freq_word = 32'hFFFFFFFF; cfg_amp_word = 12'd0; cfg_valid = 1; #10; cfg_valid = 0;

        // latch phase
        #100; frame_sync = 1; #10; frame_sync = 0;

        #1000;
        $finish;
    end

    always #5 clk = ~clk; // 100MHz clock
endmodule
