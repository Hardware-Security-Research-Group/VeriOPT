// Carry-Lookahead Adder (CLA) 16-bit Submodule
module cla_16bit (
    input [15:0] A,
    input [15:0] B,
    output [15:0] S,
    output C_out
);
    // Step 7: Generate and Propagate Signals
    wire [15:0] G; // Generate
    wire [15:0] P; // Propagate
    wire [15:0] C; // Carries

    // Calculate Generate and Propagate
    assign G = A & B;    // Generate: Gi = Ai & Bi
    assign P = A ^ B;    // Propagate: Pi = Ai ^ Bi

    // Step 8: Carry Lookahead Logic
    assign C[0] = 1'b0;  // Initial carry-in is 0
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
    input [32:1] A,
    input [32:1] B,
    output [32:1] S,
    output C32
);
    // Step 4: Divide Inputs
    wire [15:0] A_lower = A[16:1];
    wire [15:0] B_lower = B[16:1];
    wire [15:0] A_upper = A[32:17];
    wire [15:0] B_upper = B[32:17];

    // Step 5: Wire Connections
    wire [15:0] S_lower;
    wire [15:0] S_upper;
    wire C_lower;
    wire C_upper;

    // Step 2: Instantiate CLA Submodules
    cla_16bit cla_lower (
        .A(A_lower),
        .B(B_lower),
        .S(S_lower),
        .C_out(C_lower)
    );

    cla_16bit cla_upper (
        .A(A_upper),
        .B(B_upper),
        .S(S_upper),
        .C_out(C_upper)
    );

    // Step 6: Output Connections
    assign S[16:1] = S_lower;
    assign S[32:17] = S_upper;
    assign C32 = C_upper;
endmodule