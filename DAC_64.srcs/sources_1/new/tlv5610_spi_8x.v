`timescale 1ns / 1ps

module tlv5610_spi_8x (
    input  wire        clk,
    input  wire        rst_n,
    input  wire        start,
    input  wire [15:0] din_0,
    input  wire [15:0] din_1,
    input  wire [15:0] din_2,
    input  wire [15:0] din_3,
    input  wire [15:0] din_4,
    input  wire [15:0] din_5,
    input  wire [15:0] din_6,
    input  wire [15:0] din_7,

    output reg         busy,
    output reg  [7:0]  sclk_out,
    output reg         fs,
    output wire [7:0]  dout
);

    reg [4:0]  bit_cnt;
    reg [15:0] shift_reg [0:7];
    reg        sclk_en;

    reg [7:0]  dout_r;
    reg tx_done;
    reg        sclk;
    wire       new_sclk;

    assign dout[0] = dout_r[0];
    assign dout[1] = dout_r[1];
    assign dout[2] = dout_r[2];
    assign dout[3] = dout_r[3];
    assign dout[4] = dout_r[4];
    assign dout[5] = dout_r[5];
    assign dout[6] = dout_r[6];
    assign dout[7] = dout_r[7];

    // 在系统时钟下打一拍，精准延迟 1 个 clk 周期（即半个 sclk 周期）
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            dout_r <= 8'd0;
        end else begin
            if(fs == 1'b0) begin
                dout_r[0] <= shift_reg[0][15];
                dout_r[1] <= shift_reg[1][15];
                dout_r[2] <= shift_reg[2][15];
                dout_r[3] <= shift_reg[3][15];
                dout_r[4] <= shift_reg[4][15];
                dout_r[5] <= shift_reg[5][15];
                dout_r[6] <= shift_reg[6][15];
                dout_r[7] <= shift_reg[7][15];
            end else begin
                dout_r <= 8'd0; 
            end
        end
    end
  

    // new_sclk 在组合逻辑中计算为下一周期的 sclk 值，便于同时将该值加载到 sclk 与 sclk_out
    assign new_sclk = sclk_en ? ~sclk : 1'b0;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            sclk <= 1'b0;
            sclk_out <= 8'd0;
        end else begin
            sclk <= new_sclk;
            sclk_out <= {8{new_sclk}};
        end
    end

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            fs           <= 1'b1;
            busy         <= 1'b0;
            sclk_en      <= 1'b0;
            bit_cnt      <= 5'd0;
            tx_done       <= 1'b0;
            shift_reg[0] <= 16'd0;
            shift_reg[1] <= 16'd0;
            shift_reg[2] <= 16'd0;
            shift_reg[3] <= 16'd0;
            shift_reg[4] <= 16'd0;
            shift_reg[5] <= 16'd0;
            shift_reg[6] <= 16'd0;
            shift_reg[7] <= 16'd0;
        end else begin
            if (start && !busy) begin
                busy         <= 1'b1;
                fs           <= 1'b0;
                shift_reg[0] <= din_0;
                shift_reg[1] <= din_1;
                shift_reg[2] <= din_2;
                shift_reg[3] <= din_3;
                shift_reg[4] <= din_4;
                shift_reg[5] <= din_5;
                shift_reg[6] <= din_6;
                shift_reg[7] <= din_7;
                bit_cnt      <= 5'd16;
            end else if (busy) begin
                if(tx_done) begin
                    fs      <= 1'b1;
                    tx_done <= 1'b0;
                    busy    <= 1'b0;
                end else if (sclk == 1'b0) begin
                    sclk_en <= 1'b1;
                end else begin
                    shift_reg[0] <= {shift_reg[0][14:0], 1'b0};
                    shift_reg[1] <= {shift_reg[1][14:0], 1'b0};
                    shift_reg[2] <= {shift_reg[2][14:0], 1'b0};
                    shift_reg[3] <= {shift_reg[3][14:0], 1'b0};
                    shift_reg[4] <= {shift_reg[4][14:0], 1'b0};
                    shift_reg[5] <= {shift_reg[5][14:0], 1'b0};
                    shift_reg[6] <= {shift_reg[6][14:0], 1'b0};
                    shift_reg[7] <= {shift_reg[7][14:0], 1'b0};

                    bit_cnt <= bit_cnt - 1'b1;
                    if (bit_cnt == 5'd1) begin
                        sclk_en <= 1'b0;
                        tx_done <= 1'b1;
                    end
                end
            end
        end
    end
endmodule
