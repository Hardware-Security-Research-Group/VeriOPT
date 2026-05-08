// 16-bit Carry-Lookahead Adder Module
module cla_16bit (
    input [15:0] A,       // 16-bit input operand A
    input [15:0] B,       // 16-bit input operand B
    input C_in,           // Carry-in input for the adder
    output [15:0] S,      // 16-bit sum output
    output C_out          // Carry-out output
);
    wire [15:0] P, G;     // Propagate and Generate signals
    wire [15:0] C;        // Carry signals

    // Step 2a: Generate Propagate and Generate signals
    assign P = A ^ B;
    assign G = A & B;

    // Step 2b: Calculate carry signals using propagate and generate logic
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

    // Step 2c: Sum calculation using propagate signals and carry bits
    assign S = P ^ C[15:0];

    // Step 2d: Carry-out calculation
    assign C_out = G[15] | (P[15] & C[15]);
endmodule

// 32-bit Carry-Lookahead Adder Top Module
module adder_32bit (
    input [32:1] A,       // 32-bit input operand A
    input [32:1] B,       // 32-bit input operand B
    output [32:1] S,      // 32-bit sum output
    output C32            // Carry-out output
);
    wire C16;             // Intermediate carry-out from the first 16-bit CLA block

    // Step 3: Instantiate two 16-bit CLA blocks

    // Step 3a: First 16-bit CLA block handles lower 16 bits
    cla_16bit cla_lower (
        .A(A[16:1]),     // Lower 16 bits of operand A
        .B(B[16:1]),     // Lower 16 bits of operand B
        .C_in(1'b0),     // Initial carry-in is 0
        .S(S[16:1]),     // Lower 16 bits of sum output
        .C_out(C16)      // Carry-out to the next CLA block
    );

    // Step 3b: Second 16-bit CLA block handles upper 16 bits
    cla_16bit cla_upper (
        .A(A[32:17]),    // Upper 16 bits of operand A
        .B(B[32:17]),    // Upper 16 bits of operand B
        .C_in(C16),      // Carry-in from the first CLA block
        .S(S[32:17]),    // Upper 16 bits of sum output
        .C_out(C32)      // Final carry-out output
    );
endmodule