`timescale 1ns/1ps

// Helper module for 8-bit ripple carry adder
module rca_8bit (
    input [7:0] A,
    input [7:0] B,
    input cin,
    output [7:0] sum,
    output cout
);
    wire [7:0] carry;
    
    // Full adder for bit 0
    assign {carry[0], sum[0]} = A[0] + B[0] + cin;
    
    // Full adder for bits 1 to 7
    genvar i;
    generate
        for (i = 1; i < 8; i = i + 1) begin : gen_rca
            assign {carry[i], sum[i]} = A[i] + B[i] + carry[i-1];
        end
    endgenerate
    
    // Output the final carry out
    assign cout = carry[7];
endmodule

// Main module for pipelined 32-bit ripple carry adder
module pipelined_rca_32bit(
    input clk,
    input rst,
    input [31:0] A,
    input [31:0] B,
    input cin,
    output reg [31:0] sum,
    output reg cout
);

    // Declare pipeline registers for intermediate sums and carries
    reg [7:0] stage1_sum, stage2_sum, stage3_sum, stage4_sum;
    reg stage1_cout, stage2_cout, stage3_cout, stage4_cout;

    // Declare intermediate carry signals
    wire [7:0] sum0, sum1, sum2, sum3;
    wire c0, c1, c2, c3;

    // Stage 1: Compute sum and carry for bits 0-7
    rca_8bit rca_stage1 (
        .A(A[7:0]),
        .B(B[7:0]),
        .cin(cin),
        .sum(sum0),
        .cout(c0)
    );

    // Stage 2: Compute sum and carry for bits 8-15
    rca_8bit rca_stage2 (
        .A(A[15:8]),
        .B(B[15:8]),
        .cin(stage1_cout),
        .sum(sum1),
        .cout(c1)
    );

    // Stage 3: Compute sum and carry for bits 16-23
    rca_8bit rca_stage3 (
        .A(A[23:16]),
        .B(B[23:16]),
        .cin(stage2_cout),
        .sum(sum2),
        .cout(c2)
    );

    // Stage 4: Compute sum and carry for bits 24-31
    rca_8bit rca_stage4 (
        .A(A[31:24]),
        .B(B[31:24]),
        .cin(stage3_cout),
        .sum(sum3),
        .cout(c3)
    );

    // Pipeline register logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Initialize pipeline registers on reset
            stage1_sum <= 8'b0;
            stage1_cout <= 1'b0;
            stage2_sum <= 8'b0;
            stage2_cout <= 1'b0;
            stage3_sum <= 8'b0;
            stage3_cout <= 1'b0;
            stage4_sum <= 8'b0;
            stage4_cout <= 1'b0;
        end else begin
            // Update pipeline registers at each clock cycle with correct carry signals
            stage1_sum <= sum0;
            stage1_cout <= c0; // Ensure correct carry propagation
            stage2_sum <= sum1;
            stage2_cout <= c1; // Ensure correct carry propagation
            stage3_sum <= sum2;
            stage3_cout <= c2; // Ensure correct carry propagation
            stage4_sum <= sum3;
            stage4_cout <= c3; // Ensure correct carry propagation
        end
    end

    // Final output assignment
    always @(posedge clk) begin
        // Concatenate the pipeline stage outputs to form the final sum
        sum <= {stage4_sum, stage3_sum, stage2_sum, stage1_sum};
        // Output the final carry out
        cout <= stage4_cout;
    end

endmodule