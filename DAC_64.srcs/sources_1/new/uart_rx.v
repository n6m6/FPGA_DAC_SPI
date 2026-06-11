`timescale 1ns / 1ps

module uart_rx (
    input  wire       clk,
    input  wire       rst_n,
    input  wire       rx_pin,
    
    output reg [7:0]  rx_data,
    output reg        rx_valid
);

    parameter BAUD_DIV      = 16'd867; // 100MHz / 115200 - 1
    parameter BAUD_DIV_HALF = 16'd434;

    reg [2:0] rx_sync;
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) rx_sync <= 3'b111;
        else rx_sync <= {rx_sync[1:0], rx_pin}; // 消除亚稳态与下降沿检测
    end
    wire rx_fall = (rx_sync[2:1] == 2'b10);

    reg [3:0]  state;
    reg [15:0] baud_cnt;
    reg [2:0]  bit_cnt;
    reg [7:0]  shift_reg;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state    <= 4'd0;
            baud_cnt <= 16'd0;
            bit_cnt  <= 3'd0;
            rx_valid <= 1'b0;
        end else begin
            rx_valid <= 1'b0; // 默认拉低
            case (state)
                4'd0: begin // IDLE
                    if (rx_fall) begin
                        state    <= 4'd1;
                        baud_cnt <= 16'd0;
                    end
                end
                4'd1: begin // START BIT WAIT HALF
                    if (baud_cnt == BAUD_DIV_HALF) begin
                        if (rx_sync[2] == 1'b0) begin
                            state    <= 4'd2;
                            baud_cnt <= 16'd0;
                            bit_cnt  <= 3'd0;
                        end else state <= 4'd0; // 噪声干扰
                    end else baud_cnt <= baud_cnt + 1'b1;
                end
                4'd2: begin // DATA BITS
                    if (baud_cnt == BAUD_DIV) begin
                        baud_cnt  <= 16'd0;
                        shift_reg <= {rx_sync[2], shift_reg[7:1]}; // LSB first
                        if (bit_cnt == 3'd7) state <= 4'd3;
                        else bit_cnt <= bit_cnt + 1'b1;
                    end else baud_cnt <= baud_cnt + 1'b1;
                end
                4'd3: begin // STOP BIT
                    if (baud_cnt == BAUD_DIV) begin
                        rx_data  <= shift_reg;
                        rx_valid <= 1'b1; // 输出一个周期的有效脉冲
                        state    <= 4'd0;
                    end else baud_cnt <= baud_cnt + 1'b1;
                end
                default: state <= 4'd0;
            endcase
        end
    end
endmodule
