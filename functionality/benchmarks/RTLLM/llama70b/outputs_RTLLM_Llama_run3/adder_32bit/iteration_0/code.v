// Step 1: Design the 1-bit full adder
module full_adder(
    input A,
    input B,
    input Cin,
    output S,
    output Cout
);
    // Implement the sum bit (S) as A XOR B XOR Cin
    assign S = A ^ B ^ Cin;
    // Implement the carry-out bit (Cout) as (A AND B) OR (A AND Cin) OR (B AND Cin)
    assign Cout = (A & B) | (A & Cin) | (B & Cin);
endmodule

// Step 2: Design the 4-bit carry-lookahead adder block
module cla_4bit(
    input [4:1] A,
    input [4:1] B,
    input Cin,
    output [4:1] S,
    output Cout
);
    // Declare wires to store the carry-out bits from each full adder
    wire [3:0] Cout_temp;
    // Instantiate four 1-bit full adders
    full_adder fa1(A[1], B[1], Cin, S[1], Cout_temp[0]);
    full_adder fa2(A[2], B[2], Cout_temp[0], S[2], Cout_temp[1]);
    full_adder fa3(A[3], B[3], Cout_temp[1], S[3], Cout_temp[2]);
    full_adder fa4(A[4], B[4], Cout_temp[2], S[4], Cout_temp[3]);
    // Assign the final carry-out bit
    assign Cout = Cout_temp[3];
endmodule

// Step 3: Design the 16-bit carry-lookahead adder block
module cla_16bit(
    input [16:1] A,
    input [16:1] B,
    input Cin,
    output [16:1] S,
    output Cout
);
    // Declare wires to store the carry-out bits from each 4-bit adder
    wire [3:0] Cout_temp;
    // Instantiate four 4-bit carry-lookahead adders
    cla_4bit cla1(A[4:1], B[4:1], Cin, S[4:1], Cout_temp[0]);
    cla_4bit cla2(A[8:5], B[8:5], Cout_temp[0], S[8:5], Cout_temp[1]);
    cla_4bit cla3(A[12:9], B[12:9], Cout_temp[1], S[12:9], Cout_temp[2]);
    cla_4bit cla4(A[16:13], B[16:13], Cout_temp[2], S[16:13], Cout_temp[3]);
    // Assign the final carry-out bit
    assign Cout = Cout_temp[3];
endmodule

// Step 4: Design the 32-bit carry-lookahead adder
module adder_32bit(
    input [32:1] A,
    input [32:1] B,
    output [32:1] S,
    output C32
);
    // Declare a wire to store the carry-out bit from the first 16-bit adder
    wire Cout_temp;
    // Instantiate two 16-bit carry-lookahead adders
    cla_16bit cla1(A[16:1], B[16:1], 1'b0, S[16:1], Cout_temp);
    cla_16bit cla2(A[32:17], B[32:17], Cout_temp, S[32:17], C32);
endmodule