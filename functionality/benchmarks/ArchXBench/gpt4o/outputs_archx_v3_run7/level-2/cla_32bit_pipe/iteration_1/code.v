`timescale 1ns/1ns

// Define the main module for the pipelined 32-bit CLA Adder
module pipelined_cla_32bit(
    input clk,
    input rst,
    input [31:0] A,
    input [31:0] B,
    input cin,
    output reg [31:0] sum,
    output reg cout
);

    // Parameters
    parameter WIDTH = 32;
    parameter STAGE_WIDTH = 8;

    // Internal pipeline registers for partial sums and carry signals
    reg [7:0] p_sum_stage1, p_sum_stage2, p_sum_stage3, p_sum_stage4;
    reg p_carry_stage1, p_carry_stage2, p_carry_stage3;

    // Propagate and Generate signals
    wire [7:0] P1, P2, P3, P4;
    wire [7:0] G1, G2, G3, G4;

    // Carry signals for each stage
    wire C1, C2, C3, C4;

    // Step 2: Initialize Pipeline Registers
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset all pipeline registers
            p_sum_stage1 <= 8'd0;
            p_sum_stage2 <= 8'd0;
            p_sum_stage3 <= 8'd0;
            p_sum_stage4 <= 8'd0;
            p_carry_stage1 <= 1'b0;
            p_carry_stage2 <= 1'b0;
            p_carry_stage3 <= 1'b0;
            sum <= 32'd0;
            cout <= 1'b0;
        end else begin
            // Step 5 Fix: Calculate Partial Sums with Correct Carry Propagation
            p_sum_stage1 <= P1 ^ {7'b0, cin}; // XOR with carry-in for the first stage
            p_sum_stage2 <= P2 ^ {7'b0, p_carry_stage1}; // XOR with carry from stage 1
            p_sum_stage3 <= P3 ^ {7'b0, p_carry_stage2}; // XOR with carry from stage 2
            p_sum_stage4 <= P4 ^ {7'b0, p_carry_stage3}; // XOR with carry from stage 3

            // Step 6 Fix: Store Intermediate Carries for Synchronization
            p_carry_stage1 <= C1;
            p_carry_stage2 <= C2;
            p_carry_stage3 <= C3;

            // Step 7: Assemble the Final Output
            sum <= {p_sum_stage4, p_sum_stage3, p_sum_stage2, p_sum_stage1};
            cout <= C4; // Final carry-out from the last stage
        end
    end

    // Step 3: Implement CLA Logic for Each Stage
    // Calculate propagate and generate signals for each 8-bit segment
    assign P1 = A[7:0] ^ B[7:0];
    assign G1 = A[7:0] & B[7:0];
    assign P2 = A[15:8] ^ B[15:8];
    assign G2 = A[15:8] & B[15:8];
    assign P3 = A[23:16] ^ B[23:16];
    assign G3 = A[23:16] & B[23:16];
    assign P4 = A[31:24] ^ B[31:24];
    assign G4 = A[31:24] & B[31:24];

    // Step 4 Fix: Compute Carry Signals Using Correct CLA Equations
    assign C1 = G1[7] | (P1[7] & cin); // Correctly compute carry for stage 1
    assign C2 = G2[7] | (P2[7] & p_carry_stage1); // Use carry from previous stage
    assign C3 = G3[7] | (P3[7] & p_carry_stage2); // Use carry from previous stage
    assign C4 = G4[7] | (P4[7] & p_carry_stage3); // Use carry from previous stage

endmodule