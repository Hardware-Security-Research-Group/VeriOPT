// Step 1: Implement a 4-bit CLA block
module cla_4bit(
    input [3:0] A,
    input [3:0] B,
    input Cin,
    output [3:0] Sum,
    output Cout
);
    wire [3:0] G, P, C;

    // Generate (G) and Propagate (P) calculation
    assign G = A & B;
    assign P = A ^ B;

    // Carry calculation using CLA logic
    assign C[0] = Cin;
    assign C[1] = G[0] | (P[0] & C[0]);
    assign C[2] = G[1] | (P[1] & C[1]);
    assign C[3] = G[2] | (P[2] & C[2]);
    assign Cout = G[3] | (P[3] & C[3]);

    // Sum calculation
    assign Sum = P ^ C;
endmodule

// Step 2: Implement a 16-bit CLA block using four 4-bit CLA blocks
module cla_16bit(
    input [15:0] A,
    input [15:0] B,
    input Cin,
    output [15:0] Sum,
    output Cout
);
    wire [3:0] Carry;

    // Instantiate four 4-bit CLA blocks
    cla_4bit cla0 (.A(A[3:0]), .B(B[3:0]), .Cin(Cin), .Sum(Sum[3:0]), .Cout(Carry[0]));
    cla_4bit cla1 (.A(A[7:4]), .B(B[7:4]), .Cin(Carry[0]), .Sum(Sum[7:4]), .Cout(Carry[1]));
    cla_4bit cla2 (.A(A[11:8]), .B(B[11:8]), .Cin(Carry[1]), .Sum(Sum[11:8]), .Cout(Carry[2]));
    cla_4bit cla3 (.A(A[15:12]), .B(B[15:12]), .Cin(Carry[2]), .Sum(Sum[15:12]), .Cout(Cout));
endmodule

// Step 3: Implement the 32-bit CLA block (Top-level module)
module adder_32bit(
    input [32:1] A,
    input [32:1] B,
    output [32:1] S,
    output C32
);
    wire Carry;

    // Instantiate two 16-bit CLA blocks
    cla_16bit cla_low (.A(A[16:1]), .B(B[16:1]), .Cin(1'b0), .Sum(S[16:1]), .Cout(Carry));
    cla_16bit cla_high (.A(A[32:17]), .B(B[32:17]), .Cin(Carry), .Sum(S[32:17]), .Cout(C32));
endmodule