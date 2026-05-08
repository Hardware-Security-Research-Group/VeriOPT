`timescale 1ns/1ps

// Step 3: 8-bit Ripple Carry Adder (RCA) Module
module rca_8bit (
    input [7:0] a,
    input [7:0] b,
    input cin,
    output [7:0] sum,
    output cout
);
    assign {cout, sum} = a + b + cin;
endmodule

// Step 1: Module Declaration
module pipelined_rca_32bit (
    input clk,
    input rst,
    input [31:0] A,
    input [31:0] B,
    input cin,
    output reg [31:0] sum,
    output reg cout
);

    // Step 2: Internal Signal Declaration
    // Signals for intermediate sums
    reg [7:0] sum_stage1, sum_stage2, sum_stage3, sum_stage4;
    // Signals for carry between stages
    reg carry_stage1, carry_stage2, carry_stage3, carry_stage4;
    
    // Pipeline registers for stage 1
    reg [7:0] sum_stage1_reg;
    reg carry_stage1_reg;
    
    // Pipeline registers for stage 2
    reg [7:0] sum_stage2_reg;
    reg carry_stage2_reg;
    
    // Pipeline registers for stage 3
    reg [7:0] sum_stage3_reg;
    reg carry_stage3_reg;

    // Step 4: Pipeline Stage 1
    rca_8bit u_rca_stage1 (
        .a(A[7:0]),
        .b(B[7:0]),
        .cin(cin),
        .sum(sum_stage1),
        .cout(carry_stage1)
    );

    // Step 5: Pipeline Stage 2
    rca_8bit u_rca_stage2 (
        .a(A[15:8]),
        .b(B[15:8]),
        .cin(carry_stage1_reg),
        .sum(sum_stage2),
        .cout(carry_stage2)
    );

    // Step 6: Pipeline Stage 3
    rca_8bit u_rca_stage3 (
        .a(A[23:16]),
        .b(B[23:16]),
        .cin(carry_stage2_reg),
        .sum(sum_stage3),
        .cout(carry_stage3)
    );

    // Step 7: Pipeline Stage 4
    rca_8bit u_rca_stage4 (
        .a(A[31:24]),
        .b(B[31:24]),
        .cin(carry_stage3_reg),
        .sum(sum_stage4),
        .cout(carry_stage4)
    );

    // Step 9: Reset Logic and Step 10: Clock Synchronization
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Initialize pipeline registers to zero on reset
            sum_stage1_reg <= 8'd0;
            carry_stage1_reg <= 1'b0;
            sum_stage2_reg <= 8'd0;
            carry_stage2_reg <= 1'b0;
            sum_stage3_reg <= 8'd0;
            carry_stage3_reg <= 1'b0;
            sum <= 32'd0;
            cout <= 1'b0;
        end else begin
            // Update pipeline registers with intermediate sums and carries
            sum_stage1_reg <= sum_stage1;
            carry_stage1_reg <= carry_stage1;
            sum_stage2_reg <= sum_stage2;
            carry_stage2_reg <= carry_stage2;
            sum_stage3_reg <= sum_stage3;
            carry_stage3_reg <= carry_stage3;
            // Step 8: Sum and Carry-out Assignment
            sum <= {sum_stage4, sum_stage3_reg, sum_stage2_reg, sum_stage1_reg};
            cout <= carry_stage4;
        end
    end

endmodule