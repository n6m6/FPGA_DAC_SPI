`timescale 1ns / 1ps

module tb_dac_ctrl();

    // 1. 声明连接到顶层模块的信号
    reg        ext_clk;
    reg        ext_rst_n;
    reg        uart_rx;
    
    wire       uart_tx;
    wire [7:0] dac_sclk;
    wire [7:0] dac_fs;
    wire [7:0] dac_din;
    wire       dac_ldac;

    // 2. 实例化我们之前写的绝对顶层模�? (�? Block Design 纯代码版)
    top_dac_ctrl u_top (
        .clk(ext_clk),
        .rst_n(ext_rst_n),
        .uart_rx(uart_rx),
        .uart_tx(uart_tx),
        .dac_sclk(dac_sclk),
        .dac_fs(dac_fs),
        .dac_din(dac_din),
        .dac_ldac(dac_ldac)
    );

    // 3. 生成 50MHz 物理系统时钟 (周期 20ns)
    initial begin
        ext_clk = 1'b0;
        forever #10 ext_clk = ~ext_clk; 
    end

    // 4. 定义模拟 PC 端发�? UART 数据的任�? (Task)
    // 波特�? 115200，每�?位的时间 = 1s / 115200 �? 8680 ns
    localparam BIT_TIME = 8680; 
    
    task send_uart_byte;
        input [7:0] data;
        integer i;
        begin
            uart_rx = 1'b0;          // 起始�? (Start Bit)
            #(BIT_TIME);
            for (i = 0; i < 8; i = i + 1) begin
                uart_rx = data[i];   // 数据�? (LSB First)
                #(BIT_TIME);
            end
            uart_rx = 1'b1;          // 停止�? (Stop Bit)
            #(BIT_TIME);
        end
    endtask

    // 5. 定义模拟发�?�一条完�? 5 字节指令的任�?
    task send_cmd;
        input [5:0]  ch;         // 通道�? 0-63
        input [1:0]  wave_type;  // 波形: 0=DC, 1=Sine, 2=Tri, 3=Squ
        input [15:0] freq_word;  // 频率控制�?
        begin
            send_uart_byte(8'hAA);                      // 帧头
            send_uart_byte(8'h02);                // 通道
            send_uart_byte({2'd0, ch});                     // 幅�?�高 4 �?
            send_uart_byte(8'h02);                    // 幅�?�低 8 �?
            send_uart_byte(8'h00);          // 波形类型
            send_uart_byte(8'hFF);            // 频率字高 8 �
            #(BIT_TIME * 2); // 指令间稍作停�?
        end
    endtask

    // 6. 主测试流�?
    integer ch_idx;
    initial begin
        // A. 初始化信号，产生复位
        uart_rx   = 1'b1; // 串口空闲状�?�为高电�?
        ext_rst_n = 1'b0;
        #1000;
        ext_rst_n = 1'b1; // 释放复位
        #5000;            // 等待系统稳定

        $display("--- 仿真�?始：初始�? 64 �? DAC 输出正弦�? ---");
        
        // B. 循环 64 次，配置�?有�?�道为正弦波 (WaveType = 1)
        for (ch_idx = 0; ch_idx < 64; ch_idx = ch_idx + 1) begin
            $display("正在配置通道 %d...", ch_idx);
            // 给每个�?�道设置不同的频率控制字（比如�?�道0频率字为 0x0100，�?�道1�? 0x0101...�?
            send_cmd(ch_idx[5:0], 2'd1, (16'h0100)); 
        end
        begin
            send_uart_byte(8'hAA);             // 帧头
            send_uart_byte(8'hFE);             // 通道
            send_uart_byte(8'h01);             // 幅�?�高 4 �?
            #(BIT_TIME * 2); // 指令间稍作停�?
        end


        $display("--- 串口指令下发完毕，观察系统自动运�? ---");
        
        // C. 让系统自行运转一段较长的时间，观�? 10us 采样周期的波形生�?
        // 注意：这里等待了 5 毫秒以观察几十个完整的采样周�?
        #5000000; 
        begin
            send_uart_byte(8'hAA);             // 帧头
            send_uart_byte(8'hFE);             // 通道
            send_uart_byte(8'h00);             // 幅�?�高 4 �?
            #(BIT_TIME * 2); // 指令间稍作停�?
        end
        #1000;
        $display("--- 仿真结束 ---");
        $finish;
    end

endmodule