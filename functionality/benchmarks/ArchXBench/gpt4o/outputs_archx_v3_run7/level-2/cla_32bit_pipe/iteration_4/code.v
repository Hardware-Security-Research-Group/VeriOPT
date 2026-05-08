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
    reg p_carry_stage1, p_carry_stage2, p_carry_stage3, p_carry_stage4;

    // Propagate and Generate signals
    wire [7:0] P1, P2, P3, P4;
    wire [7:0] G1, G2, G3, G4;

    // Carry signals for each stage
    wire [8:0] C1, C2, C3, C4; // Extend to 9 bits to handle carry propagation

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
            p_carry_stage4 <= 1'b0;
            sum <= 32'd0;
            cout <= 1'b0;
        end else begin
            // Step 5 Fix: Calculate Partial Sums with Correct Carry Propagation
            p_sum_stage1 <= P1 ^ C1[7:0]; // XOR with carry for the first stage
            p_sum_stage2 <= P2 ^ C2[7:0]; // XOR with carry from stage 1
            p_sum_stage3 <= P3 ^ C3[7:0]; // XOR with carry from stage 2
            p_sum_stage4 <= P4 ^ C4[7:0]; // XOR with carry from stage 3

            // Step 6 Fix: Store Intermediate Carries for Synchronization
            p_carry_stage1 <= C1[8];
            p_carry_stage2 <= C2[8];
            p_carry_stage3 <= C3[8];
            p_carry_stage4 <= C4[8];

            // Step 7: Assemble the Final Output
            sum <= {p_sum_stage4, p_sum_stage3, p_sum_stage2, p_sum_stage1};
            cout <= p_carry_stage4; // Final carry-out from the last stage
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
    assign C1[0] = cin;
    assign C1[1] = G1[0] | (P1[0] & C1[0]);
    assign C1[2] = G1[1] | (P1[1] & C1[1]);
    assign C1[3] = G1[2] | (P1[2] & C1[2]);
    assign C1[4] = G1[3] | (P1[3] & C1[3]);
    assign C1[5] = G1[4] | (P1[4] & C1[4]);
    assign C1[6] = G1[5] | (P1[5] & C1[5]);
    assign C1[7] = G1[6] | (P1[6] & C1[6]);
    assign C1[8] = G1[7] | (P1[7] & C1[7]);

    assign C2[0] = p_carry_stage1;
    assign C2[1] = G2[0] | (P2[0] & C2[0]);
    assign C2[2] = G2[1] | (P2[1] & C2[1]);
    assign C2[3] = G2[2] | (P2[2] & C2[2]);
    assign C2[4] = G2[3] | (P2[3] & C2[3]);
    assign C2[5] = G2[4] | (P2[4] & C2[4]);
    assign C2[6] = G2[5] | (P2[5] & C2[5]);
    assign C2[7] = G2[6] | (P2[6] & C2[6]);
    assign C2[8] = G2[7] | (P2[7] & C2[7]);

    assign C3[0] = p_carry_stage2;
    assign C3[1] = G3[0] | (P3[0] & C3[0]);
    assign C3[2] = G3[1] | (P3[1] & C3[1]);
    assign C3[3] = G3[2] | (P3[2] & C3[2]);
    assign C3[4] = G3[3] | (P3[3] & C3[3]);
    assign C3[5] = G3[4] | (P3[4] & C3[4]);
    assign C3[6] = G3[5] | (P3[5] & C3[5]);
    assign C3[7] = G3[6] | (P3[6] & C3[6]);
    assign C3[8] = G3[7] | (P3[7] & C3[7]);

    assign C4[0] = p_carry_stage3;
    assign C4[1] = G4[0] | (P4[0] & C4[0]);
    assign C4[2] = G4[1] | (P4[1] & C4[1]);
    assign C4[3] = G4[2] | (P4[2] & C4[2]);
    assign C4[4] = G4[3] | (P4[3] & C4[3]);
    assign C4[5] = G4[4] | (P4[4] & C4[4]);
    assign C4[6] = G4[5] | (P4[5] & C4[5]);
    assign C4[7] = G4[6] | (P4[6] & C4[6]);
    assign C4[8] = G4[7] | (P4[7] & C4[7]);

endmodule