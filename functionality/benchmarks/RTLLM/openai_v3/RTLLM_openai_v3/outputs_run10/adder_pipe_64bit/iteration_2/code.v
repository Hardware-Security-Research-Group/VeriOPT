`timescale 1ns/1ps

// Fixed: Removed unnecessary parameter STG_WIDTH in the module instantiation
module adder_pipe_64bit #(
    parameter DATA_WIDTH = 64  // Parameter for data width
)(
    input wire clk,                      // Clock input
    input wire rst_n,                    // Active low reset signal
    input wire i_en,                     // Enable signal for addition operation
    input wire [DATA_WIDTH-1:0] adda,    // 64-bit input operand A
    input wire [DATA_WIDTH-1:0] addb,    // 64-bit input operand B
    output reg [DATA_WIDTH:0] result,    // 65-bit output representing the sum of adda and addb
    output reg o_en                      // Output enable signal
);

    // Parameters and Internal Signals
    reg [31:0] stage1_sum;      // Stage 1 partial sum
    reg stage1_carry;           // Stage 1 carry
    reg [31:0] stage2_sum;      // Stage 2 partial sum
    reg stage2_carry;           // Stage 2 carry

    reg stage1_en;              // Stage 1 enable signal
    reg stage2_en;              // Stage 2 enable signal

    // Stage 1 - Partial Sum Calculation
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            stage1_sum <= 32'b0;
            stage1_carry <= 1'b0;
            stage1_en <= 1'b0;
        end else if (i_en) begin
            {stage1_carry, stage1_sum} <= adda[31:0] + addb[31:0];
            stage1_en <= i_en;
        end
    end

    // Stage 2 - Final Sum Calculation
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            stage2_sum <= 32'b0;
            stage2_carry <= 1'b0;
            stage2_en <= 1'b0;
        end else if (stage1_en) begin
            {stage2_carry, stage2_sum} <= adda[63:32] + addb[63:32] + stage1_carry;
            stage2_en <= stage1_en;
        end
    end

    // Output Enable Signal and Result Assignment
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            result <= {(DATA_WIDTH+1){1'b0}};  // Fixed: Adjusted to parameterized width
            o_en <= 1'b0;
        end else if (stage2_en) begin
            result <= {stage2_carry, stage2_sum, stage1_sum};
            o_en <= stage2_en;
        end
    end

endmodule