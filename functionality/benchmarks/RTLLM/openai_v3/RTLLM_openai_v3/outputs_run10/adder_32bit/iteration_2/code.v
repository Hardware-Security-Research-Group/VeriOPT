// Carry-Lookahead Adder (CLA) 16-bit Submodule
module cla_16bit (
    input [15:0] A,
    input [15:0] B,
    input C_in,           // Fix: Add carry-in input for proper carry propagation
    output [15:0] S,
    output C_out
);
    wire [15:0] G; // Generate
    wire [15:0] P; // Propagate
    wire [15:0] C; // Carries

    // Calculate Generate and Propagate
    assign G = A & B;    // Generate: Gi = Ai & Bi
    assign P = A ^ B;    // Propagate: Pi = Ai ^ Bi

    // Carry Lookahead Logic: Calculate Carries
    assign C[0] = C_in;  // Fix: Initial carry-in is now from input
    assign C[1] = G[0] | (P[0] & C[0]);
    assign C[2] = G[1] | (P[1] & C[1]);
    assign C[3] = G[2] | (P[2] & C[2]);
    assign C[4] = G[3] | (P[3] & C[3]);
    assign C[5] = G[4] | (P[4] & C[4]);
    assign C[6] = G[5] | (P[5] & C[5]);
    assign C[7] = G[6] | (P[6] & C[6]);
    assign C[8] = G[7] | (P[7] & C[7]);
    assign C[9] = G[8] | (P[8] & C[8]);
    assign C[10] = G[9] | (P[9] & C[9]);
    assign C[11] = G[10] | (P[10] & C[10]);
    assign C[12] = G[11] | (P[11] & C[11]);
    assign C[13] = G[12] | (P[12] & C[12]);
    assign C[14] = G[13] | (P[13] & C[13]);
    assign C[15] = G[14] | (P[14] & C[14]);

    // Calculate Sum
    assign S = P ^ C;    // Si = Pi ^ Ci

    // Carry-out
    assign C_out = G[15] | (P[15] & C[15]);
endmodule

// Top Module: 32-bit Carry-Lookahead Adder
module adder_32bit (
    input [31:0] A,
    input [31:0] B,
    output [31:0] S,
    output C32
);
    // Divide Inputs
    wire [15:0] A_lower = A[15:0];
    wire [15:0] B_lower = B[15:0];
    wire [15:0] A_upper = A[31:16];
    wire [15:0] B_upper = B[31:16];

    // Wire Connections
    wire [15:0] S_lower;
    wire [15:0] S_upper;
    wire C_lower;
    wire C_upper;

    // Instantiate CLA Submodules
    cla_16bit cla_lower (
        .A(A_lower),
        .B(B_lower),
        .C_in(1'b0),       // Fix: Initial carry-in for lower block is 0
        .S(S_lower),
        .C_out(C_lower)
    );

    cla_16bit cla_upper (
        .A(A_upper),
        .B(B_upper),
        .C_in(C_lower),    // Fix: Pass carry-out from lower block as carry-in
        .S(S_upper),
        .C_out(C_upper)
    );

    // Output Connections
    assign S[15:0] = S_lower;
    assign S[31:16] = S_upper;
    assign C32 = C_upper; // Carry-out from the upper 16-bit CLA
endmodule