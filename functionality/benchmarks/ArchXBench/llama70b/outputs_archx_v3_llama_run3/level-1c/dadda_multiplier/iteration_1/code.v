// Half Adder module
module HA(
    input a, b,
    output Sum, Cout
);
    // Implement half adder logic
    assign Sum = a ^ b;
    assign Cout = a & b;
endmodule

// Carry Save Adder module
module csa(
    input A, B, Cin,
    output Y, Cout
);
    // Implement carry save adder logic
    assign Y = A ^ B ^ Cin;
    assign Cout = (A & B) | (A & Cin) | (B & Cin);
endmodule

// Dadda Multiplier module
module dadda_mult(
    input [7:0] A,
    input [7:0] B,
    output [15:0] Y
);

// Step 1: Partial Product Generation
// Generate 64 partial products using bitwise AND operations
wire [7:0] pp0, pp1, pp2, pp3, pp4, pp5, pp6, pp7;
// Fix: Explicitly declare wires for partial products
assign pp0 = {8{A[0] & B[0]}};
assign pp1 = {8{A[1] & B[0]}};
assign pp2 = {8{A[2] & B[0]}};
assign pp3 = {8{A[3] & B[0]}};
assign pp4 = {8{A[4] & B[0]}};
assign pp5 = {8{A[5] & B[0]}};
assign pp6 = {8{A[6] & B[0]}};
assign pp7 = {8{A[7] & B[0]}};

// Shift partial products to their correct positions
// Fix: Correctly shift partial products
assign pp1 = pp1 << 1;
assign pp2 = pp2 << 2;
assign pp3 = pp3 << 3;
assign pp4 = pp4 << 4;
assign pp5 = pp5 << 5;
assign pp6 = pp6 << 6;
assign pp7 = pp7 << 7;

// Step 2: Reduction Stages
// Implement reduction stages using half adders and full adders
wire [7:0] s1, c1;
wire [7:0] s2, c2;
wire [7:0] s3, c3;
wire [7:0] s4, c4;
wire [7:0] s5, c5;

// Stage 1
// Fix: Correctly implement Stage 1 reduction
HA ha1_1(.a(pp0[0]), .b(pp1[0]), .Sum(s1[0]), .Cout(c1[0]));
HA ha1_2(.a(pp0[1]), .b(pp1[1]), .Sum(s1[1]), .Cout(c1[1]));
HA ha1_3(.a(pp0[2]), .b(pp1[2]), .Sum(s1[2]), .Cout(c1[2]));
csa csa1_1(.A(pp0[3]), .B(pp1[3]), .Cin(c1[0]), .Y(s1[3]), .Cout(c1[3]));
csa csa1_2(.A(pp0[4]), .B(pp1[4]), .Cin(c1[1]), .Y(s1[4]), .Cout(c1[4]));
csa csa1_3(.A(pp0[5]), .B(pp1[5]), .Cin(c1[2]), .Y(s1[5]), .Cout(c1[5]));

// Stage 2
// Fix: Correctly implement Stage 2 reduction
HA ha2_1(.a(s1[0]), .b(s1[2]), .Sum(s2[0]), .Cout(c2[0]));
HA ha2_2(.a(s1[1]), .b(s1[3]), .Sum(s2[1]), .Cout(c2[1]));
csa csa2_1(.A(s1[4]), .B(pp2[0]), .Cin(c2[0]), .Y(s2[2]), .Cout(c2[2]));
csa csa2_2(.A(s1[5]), .B(pp2[1]), .Cin(c2[1]), .Y(s2[3]), .Cout(c2[3]));

// Stage 3
// Fix: Correctly implement Stage 3 reduction
HA ha3_1(.a(s2[0]), .b(s2[2]), .Sum(s3[0]), .Cout(c3[0]));
csa csa3_1(.A(s2[1]), .B(s2[3]), .Cin(c3[0]), .Y(s3[1]), .Cout(c3[1]));
csa csa3_2(.A(pp3[0]), .B(pp4[0]), .Cin(c3[1]), .Y(s3[2]), .Cout(c3[2]));

// Stage 4
// Fix: Correctly implement Stage 4 reduction
HA ha4_1(.a(s3[0]), .b(s3[2]), .Sum(s4[0]), .Cout(c4[0]));
csa csa4_1(.A(s3[1]), .B(pp5[0]), .Cin(c4[0]), .Y(s4[1]), .Cout(c4[1]));

// Stage 5
// Fix: Correctly implement Stage 5 reduction
HA ha5_1(.a(s4[0]), .b(s4[1]), .Sum(Y[0]), .Cout(Y[1]));
csa csa5_1(.A(pp6[0]), .B(pp7[0]), .Cin(Y[1]), .Y(Y[2]), .Cout(Y[3]));
csa csa5_2(.A(pp6[1]), .B(pp7[1]), .Cin(Y[3]), .Y(Y[4]), .Cout(Y[5]));
csa csa5_3(.A(pp6[2]), .B(pp7[2]), .Cin(Y[5]), .Y(Y[6]), .Cout(Y[7]));
csa csa5_4(.A(pp6[3]), .B(pp7[3]), .Cin(Y[7]), .Y(Y[8]), .Cout(Y[9]));
csa csa5_5(.A(pp6[4]), .B(pp7[4]), .Cin(Y[9]), .Y(Y[10]), .Cout(Y[11]));
csa csa5_6(.A(pp6[5]), .B(pp7[5]), .Cin(Y[11]), .Y(Y[12]), .Cout(Y[13]));
csa csa5_7(.A(pp6[6]), .B(pp7[6]), .Cin(Y[13]), .Y(Y[14]), .Cout(Y[15]));

endmodule