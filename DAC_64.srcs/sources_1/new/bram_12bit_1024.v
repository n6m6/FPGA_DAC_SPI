`timescale 1ns / 1ps

module bram_12bit_1024 (
    input  wire        clk,
    input  wire        we,
    input  wire [9:0]  addr_wr,
    input  wire [11:0] din,
    input  wire [9:0]  addr_rd,
    output reg  [11:0] dout
);

    reg [11:0] mem [0:1023];

    always @(posedge clk) begin
        if (we) mem[addr_wr] <= din;
        dout <= mem[addr_rd];
    end
endmodule
