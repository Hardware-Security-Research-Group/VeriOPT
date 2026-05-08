// Module for a 4-bit Carry Lookahead Adder (CLA)
module cla_4bit (
    input [3:0] A,   // 4-bit input operand A
    input [3:0] B,   // 4-bit input operand B
    input Cin,       // Carry-in input
    output [3:0] S,  // 4-bit sum output
    output Cout      // Carry-out output
);
    wire [3:0] P, G; // Propagate and generate signals
    wire [3:1] C;    // Internal carry signals

    // Step 1: Generate Propagate and Generate Signals
    assign P = A ^ B;     // Propagate signal: P[i] = A[i] ^ B[i]
    assign G = A & B;     // Generate signal: G[i] = A[i] & B[i]

    // Step 2: Carry Lookahead Logic
    assign C[1] = G[0] | (P[0] & Cin);
    assign C[2] = G[1] | (P[1] & G[0]) | (P[1] & P[0] & Cin);
    assign C[3] = G[2] | (P[2] & G[1]) | (P[2] & P[1] & G[0]) | (P[2] & P[1] & P[0] & Cin);
    assign Cout = G[3] | (P[3] & G[2]) | (P[3] & P[2] & G[1]) | (P[3] & P[2] & P[1] & G[0]) | (P[3] & P[2] & P[1] & P[0] & Cin);

    // Step 3: Sum Computation
    assign S = P ^ {C[3], C[2], C[1], Cin}; // Sum: S[i] = P[i] ^ C[i]
endmodule

// Module for a 16-bit Carry Lookahead Adder using four 4-bit CLA blocks
module cla_16bit (
    input [15:0] A,   // 16-bit input operand A
    input [15:0] B,   // 16-bit input operand B
    input Cin,        // Carry-in input
    output [15:0] S,  // 16-bit sum output
    output Cout       // Carry-out output
);
    wire [3:0] C; // Internal carry signals between 4-bit blocks

    // Step 1: Instantiate four 4-bit CLA blocks
    cla_4bit cla0 (.A(A[3:0]), .B(B[3:0]), .Cin(Cin), .S(S[3:0]), .Cout(C[0]));
    cla_4bit cla1 (.A(A[7:4]), .B(B[7:4]), .Cin(C[0]), .S(S[7:4]), .Cout(C[1]));
    cla_4bit cla2 (.A(A[11:8]), .B(B[11:8]), .Cin(C[1]), .S(S[11:8]), .Cout(C[2]));
    cla_4bit cla3 (.A(A[15:12]), .B(B[15:12]), .Cin(C[2]), .S(S[15:12]), .Cout(Cout));
endmodule

// Top module for a 32-bit Carry Lookahead Adder using two 16-bit CLA blocks
module adder_32bit (
    input [32:1] A,   // 32-bit input operand A
    input [32:1] B,   // 32-bit input operand B
    output [32:1] S,  // 32-bit sum output
    output C32        // Carry-out output
);
    wire C16; // Internal carry signal between 16-bit blocks

    // Step 1: Instantiate two 16-bit CLA blocks
    cla_16bit cla_low (.A(A[16:1]), .B(B[16:1]), .Cin(1'b0), .S(S[16:1]), .Cout(C16));
    cla_16bit cla_high (.A(A[32:17]), .B(B[32:17]), .Cin(C16), .S(S[32:17]), .Cout(C32));
endmodule