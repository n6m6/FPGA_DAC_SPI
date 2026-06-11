`timescale 1ns / 1ps

module uart_tx (
    input  wire       clk,
    input  wire       rst_n,
    
    input  wire       ack_trigger,
    input  wire [7:0] ack_ch,
    input  wire [1:0] ack_wave_type,
    
    output reg        tx_pin
);

    parameter BAUD_DIV = 16'd867; // 100MHz / 115200 - 1

    reg [7:0]  tx_fifo [0:2]; // 简易三字节缓冲
    reg [2:0]  tx_bytes_cnt;
    
    reg [3:0]  state;
    reg [15:0] baud_cnt;
    reg [2:0]  bit_cnt;
    reg [7:0]  shift_reg;
    reg        tx_busy;

    // 装载应答数据
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) tx_bytes_cnt <= 2'd0;
        else if (ack_trigger) begin
            tx_fifo[0] <= 8'hBB; // ACK Header
            tx_fifo[1] <= ack_ch;
            tx_fifo[2] <= {6'b0, ack_wave_type};
            tx_bytes_cnt <= 3'd3;
        end else if (tx_bytes_cnt > 0 && !tx_busy && state == 0) begin
            tx_bytes_cnt <= tx_bytes_cnt - 1'b1;
        end
    end

    // 发送状态机
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state    <= 4'd0;
            tx_pin   <= 1'b1;
            tx_busy  <= 1'b0;
            baud_cnt <= 0;
        end else begin
            case (state)
                4'd0: begin
                    if (tx_bytes_cnt > 0 && !tx_busy) begin
                        if (tx_bytes_cnt == 3'd3) shift_reg <= tx_fifo[0];
                        else if (tx_bytes_cnt == 3'd2) shift_reg <= tx_fifo[1];
                        else shift_reg <= tx_fifo[2];
                        tx_busy   <= 1'b1;
                        tx_pin    <= 1'b0; // Start bit
                        state     <= 4'd1;
                        baud_cnt  <= 0;
                    end
                end
                4'd1: begin // Start bit hold
                    if (baud_cnt == BAUD_DIV) begin
                        state    <= 4'd2;
                        baud_cnt <= 0;
                        bit_cnt  <= 0;
                        tx_pin   <= shift_reg[0];
                    end else baud_cnt <= baud_cnt + 1'b1;
                end
                4'd2: begin // Data bits
                    if (baud_cnt == BAUD_DIV) begin
                        baud_cnt <= 0;
                        if (bit_cnt == 3'd7) begin
                            state  <= 4'd3;
                            tx_pin <= 1'b1; // Stop bit
                        end else begin
                            bit_cnt <= bit_cnt + 1'b1;
                            shift_reg <= {1'b0, shift_reg[7:1]};
                            tx_pin  <= shift_reg[1];
                        end
                    end else baud_cnt <= baud_cnt + 1'b1;
                end
                4'd3: begin // Stop bit hold
                    if (baud_cnt == BAUD_DIV) begin
                        state   <= 4'd0;
                        tx_busy <= 1'b0;
                    end else baud_cnt <= baud_cnt + 1'b1;
                end
            endcase
        end
    end
endmodule
