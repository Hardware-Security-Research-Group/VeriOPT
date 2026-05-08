`timescale 1ns/1ps

// 8-bit Ripple Carry Adder (RCA) Module
module rca_8bit (
    input [7:0] a,
    input [7:0] b,
    input cin,
    output [7:0] sum,
    output cout
);
    // Simple 8-bit addition with carry-in
    assign {cout, sum} = a + b + cin;
endmodule

// Pipelined 32-bit Ripple Carry Adder
module pipelined_rca_32bit (
    input clk,
    input rst,
    input [31:0] A,
    input [31:0] B,
    input cin,
    output reg [31:0] sum,
    output reg cout
);

    // Internal Signal Declaration
    reg [7:0] sum_stage1, sum_stage2, sum_stage3, sum_stage4;
    reg carry_stage1, carry_stage2, carry_stage3, carry_stage4;
    
    // Pipeline registers to hold intermediate sums and carry signals
    reg [7:0] sum_stage1_reg, sum_stage2_reg, sum_stage3_reg;
    reg carry_stage1_reg, carry_stage2_reg, carry_stage3_reg;

    // Stage 1: Compute sum and carry for the first 8 bits
    rca_8bit u_rca_stage1 (
        .a(A[7:0]),
        .b(B[7:0]),
        .cin(cin),
        .sum(sum_stage1),
        .cout(carry_stage1)
    );

    // Stage 2: Compute sum and carry for the second 8 bits
    rca_8bit u_rca_stage2 (
        .a(A[15:8]),
        .b(B[15:8]),
        .cin(carry_stage1_reg), // Use registered carry from stage 1
        .sum(sum_stage2),
        .cout(carry_stage2)
    );

    // Stage 3: Compute sum and carry for the third 8 bits
    rca_8bit u_rca_stage3 (
        .a(A[23:16]),
        .b(B[23:16]),
        .cin(carry_stage2_reg), // Use registered carry from stage 2
        .sum(sum_stage3),
        .cout(carry_stage3)
    );

    // Stage 4: Compute sum and carry for the last 8 bits
    rca_8bit u_rca_stage4 (
        .a(A[31:24]),
        .b(B[31:24]),
        .cin(carry_stage3_reg), // Use registered carry from stage 3
        .sum(sum_stage4),
        .cout(carry_stage4)
    );

    // Debugging Probes for Carry Signals - For tracing values during simulation
    wire [7:0] dbg_sum_stage1, dbg_sum_stage2, dbg_sum_stage3, dbg_sum_stage4;
    wire dbg_carry_stage1, dbg_carry_stage2, dbg_carry_stage3, dbg_carry_stage4;

    // Debug Assignments
    assign dbg_sum_stage1 = sum_stage1;
    assign dbg_sum_stage2 = sum_stage2;
    assign dbg_sum_stage3 = sum_stage3;
    assign dbg_sum_stage4 = sum_stage4;
    assign dbg_carry_stage1 = carry_stage1;
    assign dbg_carry_stage2 = carry_stage2;
    assign dbg_carry_stage3 = carry_stage3;
    assign dbg_carry_stage4 = carry_stage4;

    // Reset Logic and Clock Synchronization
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
            // Sum and Carry-out Assignment
            sum <= {sum_stage4, sum_stage3_reg, sum_stage2_reg, sum_stage1_reg};
            cout <= carry_stage4;
        end
    end

endmodule