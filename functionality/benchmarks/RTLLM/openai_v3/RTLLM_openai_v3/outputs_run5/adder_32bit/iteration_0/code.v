// Module for 16-bit Carry-Lookahead Adder
module cla_16bit (
    input [15:0] A,       // 16-bit input operand A
    input [15:0] B,       // 16-bit input operand B
    input Cin,            // Carry-in input
    output [15:0] S,      // 16-bit sum output
    output Cout           // Carry-out output
);

    // Intermediate wires for generate and propagate signals
    wire [15:0] G, P;
    // Intermediate wires for carry
    wire [15:0] C;

    // Generate and Propagate Logic
    assign G = A & B;     // Generate: G[i] = A[i] & B[i]
    assign P = A ^ B;     // Propagate: P[i] = A[i] ^ B[i]

    // Carry Lookahead Logic
    assign C[0] = Cin;    // Initial carry-in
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
    assign Cout = G[15] | (P[15] & C[15]);

    // Sum Calculation
    assign S = P ^ C;     // S[i] = P[i] ^ C[i]
endmodule

// Top-level module for 32-bit Carry-Lookahead Adder
module adder_32bit (
    input [32:1] A,       // 32-bit input operand A
    input [32:1] B,       // 32-bit input operand B
    output [32:1] S,      // 32-bit sum output
    output C32            // Carry-out output
);

    // Intermediate wires for carries between 16-bit CLAs
    wire C16;

    // Instantiate first 16-bit CLA for lower 16 bits
    cla_16bit cla1 (
        .A(A[16:1]),
        .B(B[16:1]),
        .Cin(1'b0),       // Initial carry-in is 0
        .S(S[16:1]),
        .Cout(C16)
    );

    // Instantiate second 16-bit CLA for upper 16 bits
    cla_16bit cla2 (
        .A(A[32:17]),
        .B(B[32:17]),
        .Cin(C16),        // Carry-in from first CLA
        .S(S[32:17]),
        .Cout(C32)
    );

endmodule