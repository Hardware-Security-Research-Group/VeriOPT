// Half Adder module
module HA(
    input a, b,
    output Sum, Cout
);
    assign Sum = a ^ b;
    assign Cout = a & b;
endmodule

// Carry Save Adder module
module csa(
    input A, B, Cin,
    output Y, Cout
);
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
assign pp0 = A[0] & B;
assign pp1 = A[1] & B;
assign pp2 = A[2] & B;
assign pp3 = A[3] & B;
assign pp4 = A[4] & B;
assign pp5 = A[5] & B;
assign pp6 = A[6] & B;
assign pp7 = A[7] & B;

// Step 2: Stage 1 Reduction (8->6)
// 3 Half Adders and 3 Full Adders
wire [5:0] s1; // sum outputs
wire [5:0] c1; // carry outputs
HA ha1_1(.a(pp0[0]), .b(pp1[0]), .Sum(s1[0]), .Cout(c1[0]));
HA ha1_2(.a(pp0[1]), .b(pp1[1]), .Sum(s1[1]), .Cout(c1[1]));
HA ha1_3(.a(pp0[2]), .b(pp1[2]), .Sum(s1[2]), .Cout(c1[2]));
csa csa1_1(.A(pp0[3]), .B(pp1[3]), .Cin(c1[0]), .Y(s1[3]), .Cout(c1[3]));
csa csa1_2(.A(pp0[4]), .B(pp1[4]), .Cin(c1[1]), .Y(s1[4]), .Cout(c1[4]));
csa csa1_3(.A(pp0[5]), .B(pp1[5]), .Cin(c1[2]), .Y(s1[5]), .Cout(c1[5]));

// Step 3: Stage 2 Reduction (6->4)
// 2 Half Adders and 12 Full Adders
wire [13:0] s2; // sum outputs
wire [13:0] c2; // carry outputs
HA ha2_1(.a(s1[0]), .b(s1[2]), .Sum(s2[0]), .Cout(c2[0]));
HA ha2_2(.a(s1[1]), .b(s1[3]), .Sum(s2[1]), .Cout(c2[1]));
csa csa2_1(.A(s1[4]), .B(pp2[0]), .Cin(c2[0]), .Y(s2[2]), .Cout(c2[2]));
csa csa2_2(.A(s1[5]), .B(pp2[1]), .Cin(c2[1]), .Y(s2[3]), .Cout(c2[3]));
csa csa2_3(.A(pp2[2]), .B(pp3[0]), .Cin(c2[2]), .Y(s2[4]), .Cout(c2[4]));
csa csa2_4(.A(pp2[3]), .B(pp3[1]), .Cin(c2[3]), .Y(s2[5]), .Cout(c2[5]));
csa csa2_5(.A(pp2[4]), .B(pp3[2]), .Cin(c2[4]), .Y(s2[6]), .Cout(c2[6]));
csa csa2_6(.A(pp2[5]), .B(pp3[3]), .Cin(c2[5]), .Y(s2[7]), .Cout(c2[7]));
csa csa2_7(.A(pp2[6]), .B(pp3[4]), .Cin(c2[6]), .Y(s2[8]), .Cout(c2[8]));
csa csa2_8(.A(pp2[7]), .B(pp3[5]), .Cin(c2[7]), .Y(s2[9]), .Cout(c2[9]));
csa csa2_9(.A(pp3[6]), .B(pp4[0]), .Cin(c2[8]), .Y(s2[10]), .Cout(c2[10]));
csa csa2_10(.A(pp3[7]), .B(pp4[1]), .Cin(c2[9]), .Y(s2[11]), .Cout(c2[11]));
csa csa2_11(.A(pp4[2]), .B(pp5[0]), .Cin(c2[10]), .Y(s2[12]), .Cout(c2[12]));
csa csa2_12(.A(pp4[3]), .B(pp5[1]), .Cin(c2[11]), .Y(s2[13]), .Cout(c2[13]));

// Step 4: Stage 3 Reduction (4->3)
// 1 Half Adder and 9 Full Adders
wire [9:0] s3; // sum outputs
wire [9:0] c3; // carry outputs
HA ha3_1(.a(s2[0]), .b(s2[4]), .Sum(s3[0]), .Cout(c3[0]));
csa csa3_1(.A(s2[1]), .B(s2[5]), .Cin(c3[0]), .Y(s3[1]), .Cout(c3[1]));
csa csa3_2(.A(s2[2]), .B(s2[6]), .Cin(c3[1]), .Y(s3[2]), .Cout(c3[2]));
csa csa3_3(.A(s2[3]), .B(s2[7]), .Cin(c3[2]), .Y(s3[3]), .Cout(c3[3]));
csa csa3_4(.A(s2[8]), .B(pp5[2]), .Cin(c3[3]), .Y(s3[4]), .Cout(c3[4]));
csa csa3_5(.A(s2[9]), .B(pp5[3]), .Cin(c3[4]), .Y(s3[5]), .Cout(c3[5]));
csa csa3_6(.A(s2[10]), .B(pp5[4]), .Cin(c3[5]), .Y(s3[6]), .Cout(c3[6]));
csa csa3_7(.A(s2[11]), .B(pp5[5]), .Cin(c3[6]), .Y(s3[7]), .Cout(c3[7]));
csa csa3_8(.A(s2[12]), .B(pp5[6]), .Cin(c3[7]), .Y(s3[8]), .Cout(c3[8]));
csa csa3_9(.A(s2[13]), .B(pp5[7]), .Cin(c3[8]), .Y(s3[9]), .Cout(c3[9]));

// Step 5: Stage 4 Reduction (3->2)
// 1 Half Adder and 11 Full Adders
wire [11:0] s4; // sum outputs
wire [11:0] c4; // carry outputs
HA ha4_1(.a(s3[0]), .b(s3[4]), .Sum(s4[0]), .Cout(c4[0]));
csa csa4_1(.A(s3[1]), .B(s3[5]), .Cin(c4[0]), .Y(s4[1]), .Cout(c4[1]));
csa csa4_2(.A(s3[2]), .B(s3[6]), .Cin(c4[1]), .Y(s4[2]), .Cout(c4[2]));
csa csa4_3(.A(s3[3]), .B(s3[7]), .Cin(c4[2]), .Y(s4[3]), .Cout(c4[3]));
csa csa4_4(.A(s3[8]), .B(pp6[0]), .Cin(c4[3]), .Y(s4[4]), .Cout(c4[4]));
csa csa4_5(.A(s3[9]), .B(pp6[1]), .Cin(c4[4]), .Y(s4[5]), .Cout(c4[5]));
csa csa4_6(.A(pp6[2]), .B(pp6[3]), .Cin(c4[5]), .Y(s4[6]), .Cout(c4[6]));
csa csa4_7(.A(pp6[4]), .B(pp6[5]), .Cin(c4[6]), .Y(s4[7]), .Cout(c4[7]));
csa csa4_8(.A(pp6[6]), .B(pp6[7]), .Cin(c4[7]), .Y(s4[8]), .Cout(c4[8]));
csa csa4_9(.A(pp7[0]), .B(pp7[1]), .Cin(c4[8]), .Y(s4[9]), .Cout(c4[9]));
csa csa4_10(.A(pp7[2]), .B(pp7[3]), .Cin(c4[9]), .Y(s4[10]), .Cout(c4[10]));
csa csa4_11(.A(pp7[4]), .B(pp7[5]), .Cin(c4[10]), .Y(s4[11]), .Cout(c4[11]));

// Step 6: Stage 5 Reduction (2->1)
// 1 Half Adder and 13 Full Adders
wire [13:0] c5; // carry outputs
HA ha5_1(.a(s4[0]), .b(s4[4]), .Sum(Y[0]), .Cout(c5[0]));
csa csa5_1(.A(s4[1]), .B(s4[5]), .Cin(c5[0]), .Y(Y[1]), .Cout(c5[1]));
csa csa5_2(.A(s4[2]), .B(s4[6]), .Cin(c5[1]), .Y(Y[2]), .Cout(c5[2]));
csa csa5_3(.A(s4[3]), .B(s4[7]), .Cin(c5[2]), .Y(Y[3]), .Cout(c5[3]));
csa csa5_4(.A(s4[8]), .B(pp7[6]), .Cin(c5[3]), .Y(Y[4]), .Cout(c5[4]));
csa csa5_5(.A(s4[9]), .B(pp7[7]), .Cin(c5[4]), .Y(Y[5]), .Cout(c5[5]));
csa csa5_6(.A(pp7[0]), .B(pp7[1]), .Cin(c5[5]), .Y(Y[6]), .Cout(c5[6]));
csa csa5_7(.A(pp7[2]), .B(pp7[3]), .Cin(c5[6]), .Y(Y[7]), .Cout(c5[7]));
csa csa5_8(.A(pp7[4]), .B(pp7[5]), .Cin(c5[7]), .Y(Y[8]), .Cout(c5[8]));
csa csa5_9(.A(pp6[0]), .B(pp6[1]), .Cin(c5[8]), .Y(Y[9]), .Cout(c5[9]));
csa csa5_10(.A(pp6[2]), .B(pp6[3]), .Cin(c5[9]), .Y(Y[10]), .Cout(c5[10]));
csa csa5_11(.A(pp6[4]), .B(pp6[5]), .Cin(c5[10]), .Y(Y[11]), .Cout(c5[11]));
csa csa5_12(.A(pp6[6]), .B(pp6[7]), .Cin(c5[11]), .Y(Y[12]), .Cout(c5[12]));
csa csa5_13(.A(pp5[0]), .B(pp5[1]), .Cin(c5[12]), .Y(Y[13]), .Cout(c5[13]));
assign Y[14] = c5[13];
assign Y[15] = 1'b0;

endmodule