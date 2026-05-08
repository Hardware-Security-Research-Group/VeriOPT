// Step 1: Define the Half Adder (HA) submodule
module HA(
    input a, b,
    output Sum, Cout
);
    assign Sum = a ^ b;
    assign Cout = a & b;
endmodule

// Step 1: Define the Carry Save Adder (CSA) submodule
module CSA(
    input A, B, Cin,
    output Y, Cout
);
    assign Y = A ^ B ^ Cin;
    assign Cout = (A & B) | (A & Cin) | (B & Cin);
endmodule

// Step 2-10: Implement the Dadda Multiplier
module dadda_mult(
    input [7:0] A,
    input [7:0] B,
    output [15:0] Y
);

// Step 2: Generate Partial Products
wire [7:0] pp0, pp1, pp2, pp3, pp4, pp5, pp6, pp7;

// Generate partial products using bitwise AND operations
genvar i;
generate
    for (i = 0; i < 8; i = i + 1) begin
        assign pp0[i] = A[0] & B[i];
        assign pp1[i] = A[1] & B[i];
        assign pp2[i] = A[2] & B[i];
        assign pp3[i] = A[3] & B[i];
        assign pp4[i] = A[4] & B[i];
        assign pp5[i] = A[5] & B[i];
        assign pp6[i] = A[6] & B[i];
        assign pp7[i] = A[7] & B[i];
    end
endgenerate

// Step 3: Implement Stage 1 Reduction (8→6 rows)
wire [5:0] s1;
wire [5:0] c1;

// Use 3 Half Adders (HAs) and 3 Carry Save Adders (CSAs) for reduction
HA ha0(pp0[0], pp1[0], s1[0], c1[0]);
HA ha1(pp0[1], pp1[1], s1[1], c1[1]);
HA ha2(pp0[2], pp1[2], s1[2], c1[2]);
CSA csa0(pp0[3], pp1[3], c1[0], s1[3], c1[3]);
CSA csa1(pp0[4], pp1[4], c1[1], s1[4], c1[4]);
CSA csa2(pp0[5], pp1[5], c1[2], s1[5], c1[5]);

// Step 4: Implement Stage 2 Reduction (6→4 rows)
wire [13:0] s2;
wire [13:0] c2;

// Use 2 Half Adders (HAs) and 12 Carry Save Adders (CSAs) for reduction
HA ha3(s1[0], s1[1], s2[0], c2[0]);
HA ha4(s1[2], s1[3], s2[1], c2[1]);
CSA csa3(s1[4], s1[5], c2[0], s2[2], c2[2]);
CSA csa4(s1[4], s1[5], c2[1], s2[3], c2[3]);
CSA csa5(pp2[0], pp3[0], c1[0], s2[4], c2[4]);
CSA csa6(pp2[1], pp3[1], c1[1], s2[5], c2[5]);
CSA csa7(pp2[2], pp3[2], c1[2], s2[6], c2[6]);
CSA csa8(pp2[3], pp3[3], c1[3], s2[7], c2[7]);
CSA csa9(pp2[4], pp3[4], c1[4], s2[8], c2[8]);
CSA csa10(pp2[5], pp3[5], c1[5], s2[9], c2[9]);
CSA csa11(pp2[6], pp3[6], c1[0], s2[10], c2[10]);
CSA csa12(pp2[7], pp3[7], c1[1], s2[11], c2[11]);
CSA csa13(pp4[0], pp5[0], c2[0], s2[12], c2[12]);
CSA csa14(pp4[1], pp5[1], c2[1], s2[13], c2[13]);

// Step 5: Implement Stage 3 Reduction (4→3 rows)
wire [9:0] s3;
wire [9:0] c3;

// Use 1 Half Adder (HA) and 9 Carry Save Adders (CSAs) for reduction
HA ha5(s2[0], s2[1], s3[0], c3[0]);
CSA csa15(s2[2], s2[3], c2[0], s3[1], c3[1]);
CSA csa16(s2[4], s2[5], c2[1], s3[2], c3[2]);
CSA csa17(s2[6], s2[7], c2[2], s3[3], c3[3]);
CSA csa18(s2[8], s2[9], c2[3], s3[4], c3[4]);
CSA csa19(s2[10], s2[11], c2[4], s3[5], c3[5]);
CSA csa20(s2[12], s2[13], c2[5], s3[6], c3[6]);
CSA csa21(pp6[0], pp7[0], c2[6], s3[7], c3[7]);
CSA csa22(pp6[1], pp7[1], c2[7], s3[8], c3[8]);
CSA csa23(pp6[2], pp7[2], c2[8], s3[9], c3[9]);

// Step 6: Implement Stage 4 Reduction (3→2 rows)
wire [11:0] s4;
wire [11:0] c4;

// Use 1 Half Adder (HA) and 11 Carry Save Adders (CSAs) for reduction
HA ha6(s3[0], s3[1], s4[0], c4[0]);
CSA csa24(s3[2], s3[3], c3[0], s4[1], c4[1]);
CSA csa25(s3[4], s3[5], c3[1], s4[2], c4[2]);
CSA csa26(s3[6], s3[7], c3[2], s4[3], c4[3]);
CSA csa27(s3[8], s3[9], c3[3], s4[4], c4[4]);
CSA csa28(pp6[3], pp7[3], c3[4], s4[5], c4[5]);
CSA csa29(pp6[4], pp7[4], c3[5], s4[6], c4[6]);
CSA csa30(pp6[5], pp7[5], c3[6], s4[7], c4[7]);
CSA csa31(pp6[6], pp7[6], c3[7], s4[8], c4[8]);
CSA csa32(pp6[7], pp7[7], c3[8], s4[9], c4[9]);
CSA csa33(pp4[2], pp5[2], c4[0], s4[10], c4[10]);
CSA csa34(pp4[3], pp5[3], c4[1], s4[11], c4[11]);

// Step 7: Implement Stage 5 Reduction (2→1 row)
wire [13:0] c5;

// Use 1 Half Adder (HA) and 13 Carry Save Adders (CSAs) for reduction
HA ha7(s4[0], s4[1], Y[0], c5[0]);
CSA csa35(s4[2], s4[3], c4[0], Y[1], c5[1]);
CSA csa36(s4[4], s4[5], c4[1], Y[2], c5[2]);
CSA csa37(s4[6], s4[7], c4[2], Y[3], c5[3]);
CSA csa38(s4[8], s4[9], c4[3], Y[4], c5[4]);
CSA csa39(s4[10], s4[11], c4[4], Y[5], c5[5]);
CSA csa40(pp4[4], pp5[4], c4[5], Y[6], c5[6]);
CSA csa41(pp4[5], pp5[5], c4[6], Y[7], c5[7]);
CSA csa42(pp4[6], pp5[6], c4[7], Y[8], c5[8]);
CSA csa43(pp4[7], pp5[7], c4[8], Y[9], c5[9]);
CSA csa44(pp6[3], pp7[3], c4[9], Y[10], c5[10]);
CSA csa45(pp6[4], pp7[4], c4[10], Y[11], c5[11]);
CSA csa46(pp6[5], pp7[5], c4[11], Y[12], c5[12]);
CSA csa47(pp6[6], pp7[6], c5[0], Y[13], c5[13]);

// Step 8: Form the Final Output
assign Y[14] = c5[1];
assign Y[15] = c5[2];

endmodule