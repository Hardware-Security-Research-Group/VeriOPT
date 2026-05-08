`timescale 1ns / 1ps

// Carry Skip Adder Block Module
module carry_skip_block (
    input [3:0] A,       // 4-bit input A
    input [3:0] B,       // 4-bit input B
    input cin,           // Carry input for the block
    output [3:0] sum,    // 4-bit sum output of the block
    output cout,         // Carry output of the block
    output propagate     // Propagate signal for the block
);
    wire [3:0] P, G;     // Propagate and Generate signals
    wire [4:0] C;        // Internal carry signals

    assign P = A ^ B;    // Propagate condition for each bit
    assign G = A & B;    // Generate condition for each bit

    // Propagate carry through each bit
    assign C[0] = cin;
    assign C[1] = G[0] | (P[0] & C[0]);
    assign C[2] = G[1] | (P[1] & C[1]);
    assign C[3] = G[2] | (P[2] & C[2]);
    assign C[4] = G[3] | (P[3] & C[3]);

    assign sum = P ^ C[3:0]; // Sum calculation
    assign cout = C[4];      // Carry-out for the block
    assign propagate = &P;   // Block is propagating if all P bits are 1
endmodule

// Top Level Carry Skip Adder 32-bit Module
module carry_skip_adder_32bit(
    input [31:0] A,      // 32-bit input A
    input [31:0] B,      // 32-bit input B
    input cin,           // Carry input
    output [31:0] sum,   // 32-bit sum output
    output cout          // Carry output
);
    // Updated carry wire to 9 bits to include final carry-out
    wire [8:0] carry; 
    wire [7:0] propagate; // Propagate signals for each block

    // Ensure carry[0] is initialized to cin
    assign carry[0] = cin; // Initial carry-in

    // Instantiate eight 4-bit carry skip blocks
    genvar i;
    generate
        for (i = 0; i < 8; i = i + 1) begin : carry_skip_blocks
            carry_skip_block block (
                .A(A[i*4 +: 4]), 
                .B(B[i*4 +: 4]),
                .cin(carry[i]),
                .sum(sum[i*4 +: 4]),
                .cout(carry[i+1]), // Connect carry-out to carry[i+1]
                .propagate(propagate[i])
            );
        end
    endgenerate

    // Connect the carry-out from the last block to cout
    assign cout = carry[8]; // Now correctly within range

    // Internal logic to skip carry based on propagate signals
    generate
        for (i = 0; i < 7; i = i + 1) begin : carry_skip_logic
            // Fix: Ensure proper handling of the carry skip logic
            assign carry[i+1] = propagate[i] ? carry[i] : carry[i+1];
        end
    endgenerate
endmodule