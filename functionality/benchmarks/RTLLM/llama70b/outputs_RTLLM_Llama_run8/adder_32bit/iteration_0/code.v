// Step 1: 1-bit full adder module
module full_adder(
    input A,
    input B,
    input Cin,
    output S,
    output Cout
);
    // Step 1a: Implement the 1-bit full adder logic
    assign S = A ^ B ^ Cin;
    assign Cout = (A & B) | (A & Cin) | (B & Cin);
endmodule

// Step 2: 4-bit carry-lookahead adder module
module cla_4bit(
    input [3:0] A,
    input [3:0] B,
    output [3:0] S,
    output Cout
);
    // Step 2a: Declare the internal wires
    wire [3:0] Cin;
    wire [3:0] P, G;
    // Step 2b: Calculate the propagate and generate signals
    assign P = A ^ B;
    assign G = A & B;
    // Step 2c: Calculate the carry-in signals
    assign Cin[0] = 0;
    assign Cin[1] = G[0];
    assign Cin[2] = G[1] | (P[1] & Cin[1]);
    assign Cin[3] = G[2] | (P[2] & Cin[2]);
    // Step 2d: Calculate the sum and carry-out signals
    assign S[0] = A[0] ^ B[0] ^ Cin[0];
    assign S[1] = A[1] ^ B[1] ^ Cin[1];
    assign S[2] = A[2] ^ B[2] ^ Cin[2];
    assign S[3] = A[3] ^ B[3] ^ Cin[3];
    assign Cout = G[3] | (P[3] & Cin[3]);
endmodule

// Step 3: 16-bit carry-lookahead adder module
module cla_16bit(
    input [15:0] A,
    input [15:0] B,
    output [15:0] S,
    output Cout
);
    // Step 3a: Instantiate four 4-bit carry-lookahead adder modules
    cla_4bit cla_0(
        .A(A[3:0]),
        .B(B[3:0]),
        .S(S[3:0]),
        .Cout()
    );
    cla_4bit cla_1(
        .A(A[7:4]),
        .B(B[7:4]),
        .S(S[7:4]),
        .Cout()
    );
    cla_4bit cla_2(
        .A(A[11:8]),
        .B(B[11:8]),
        .S(S[11:8]),
        .Cout()
    );
    cla_4bit cla_3(
        .A(A[15:12]),
        .B(B[15:12]),
        .S(S[15:12]),
        .Cout(Cout)
    );
endmodule

// Step 4: 32-bit carry-lookahead adder module
module adder_32bit(
    input [32:1] A,
    input [32:1] B,
    output [32:1] S,
    output C32
);
    // Step 4a: Instantiate two 16-bit carry-lookahead adder modules
    wire [15:0] S_0, S_1;
    wire Cout_0, Cout_1;
    cla_16bit cla_0(
        .A(A[16:1]),
        .B(B[16:1]),
        .S(S_0),
        .Cout(Cout_0)
    );
    cla_16bit cla_1(
        .A(A[32:17]),
        .B(B[32:17]),
        .S(S_1),
        .Cout(Cout_1)
    );
    // Step 4b: Assign the output signals
    assign S[16:1] = S_0;
    assign S[32:17] = S_1;
    assign C32 = Cout_1;
endmodule