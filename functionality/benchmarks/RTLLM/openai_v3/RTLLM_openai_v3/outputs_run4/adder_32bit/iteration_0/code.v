// Step 1: Define the 16-bit CLA Block
module cla_16bit (
    input [15:0] A, B,
    input C_in,
    output [15:0] S,
    output C_out
);
    wire [15:0] P, G; // Propagate and generate signals
    wire [15:0] C;    // Carry signals

    // 1b: Generate propagate and generate signals
    assign P = A ^ B;
    assign G = A & B;

    // 1c: Carry computation using propagate and generate
    assign C[0] = C_in;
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
    assign C_out = G[15] | (P[15] & C[15]);

    // 1d: Sum computation
    assign S = P ^ C;

endmodule

// Step 2: Define the 32-bit CLA Top Module
module adder_32bit (
    input [32:1] A, B,
    output [32:1] S,
    output C32
);
    wire C16; // Carry-out from the first 16-bit CLA block

    // Step 3: Instantiate the 16-bit CLA Blocks
    cla_16bit cla_lower (
        .A(A[16:1]),
        .B(B[16:1]),
        .C_in(1'b0), // Initial carry-in is 0
        .S(S[16:1]),
        .C_out(C16)  // Carry-out from the lower 16-bit
    );

    cla_16bit cla_upper (
        .A(A[32:17]),
        .B(B[32:17]),
        .C_in(C16),  // Carry-in from the lower 16-bit block
        .S(S[32:17]),
        .C_out(C32)  // Final carry-out
    );

endmodule