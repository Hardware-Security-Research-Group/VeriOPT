// Half Adder (HA) module
module HA(
    input a, b,
    output Sum, Cout
);
    assign Sum = a ^ b;
    assign Cout = a & b;
endmodule

// Carry Save Adder (CSA) module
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

    // Implementation Step 1: Partial Product Generation
    // Compute each partial product using bitwise AND operations between the corresponding bits of the two input operands (A and B)
    wire [7:0] pp0, pp1, pp2, pp3, pp4, pp5, pp6, pp7;
    assign pp0 = A[0] & B[0];
    assign pp1 = A[1] & B[0];
    assign pp2 = A[2] & B[0];
    assign pp3 = A[3] & B[0];
    assign pp4 = A[4] & B[0];
    assign pp5 = A[5] & B[0];
    assign pp6 = A[6] & B[0];
    assign pp7 = A[7] & B[0];

    assign pp0[1] = A[0] & B[1];
    assign pp1[1] = A[1] & B[1];
    assign pp2[1] = A[2] & B[1];
    assign pp3[1] = A[3] & B[1];
    assign pp4[1] = A[4] & B[1];
    assign pp5[1] = A[5] & B[1];
    assign pp6[1] = A[6] & B[1];
    assign pp7[1] = A[7] & B[1];

    assign pp0[2] = A[0] & B[2];
    assign pp1[2] = A[1] & B[2];
    assign pp2[2] = A[2] & B[2];
    assign pp3[2] = A[3] & B[2];
    assign pp4[2] = A[4] & B[2];
    assign pp5[2] = A[5] & B[2];
    assign pp6[2] = A[6] & B[2];
    assign pp7[2] = A[7] & B[2];

    assign pp0[3] = A[0] & B[3];
    assign pp1[3] = A[1] & B[3];
    assign pp2[3] = A[2] & B[3];
    assign pp3[3] = A[3] & B[3];
    assign pp4[3] = A[4] & B[3];
    assign pp5[3] = A[5] & B[3];
    assign pp6[3] = A[6] & B[3];
    assign pp7[3] = A[7] & B[3];

    assign pp0[4] = A[0] & B[4];
    assign pp1[4] = A[1] & B[4];
    assign pp2[4] = A[2] & B[4];
    assign pp3[4] = A[3] & B[4];
    assign pp4[4] = A[4] & B[4];
    assign pp5[4] = A[5] & B[4];
    assign pp6[4] = A[6] & B[4];
    assign pp7[4] = A[7] & B[4];

    assign pp0[5] = A[0] & B[5];
    assign pp1[5] = A[1] & B[5];
    assign pp2[5] = A[2] & B[5];
    assign pp3[5] = A[3] & B[5];
    assign pp4[5] = A[4] & B[5];
    assign pp5[5] = A[5] & B[5];
    assign pp6[5] = A[6] & B[5];
    assign pp7[5] = A[7] & B[5];

    assign pp0[6] = A[0] & B[6];
    assign pp1[6] = A[1] & B[6];
    assign pp2[6] = A[2] & B[6];
    assign pp3[6] = A[3] & B[6];
    assign pp4[6] = A[4] & B[6];
    assign pp5[6] = A[5] & B[6];
    assign pp6[6] = A[6] & B[6];
    assign pp7[6] = A[7] & B[6];

    assign pp0[7] = A[0] & B[7];
    assign pp1[7] = A[1] & B[7];
    assign pp2[7] = A[2] & B[7];
    assign pp3[7] = A[3] & B[7];
    assign pp4[7] = A[4] & B[7];
    assign pp5[7] = A[5] & B[7];
    assign pp6[7] = A[6] & B[7];
    assign pp7[7] = A[7] & B[7];

    // Implementation Step 2: Stage 1 - Reduction from 8 to 6 rows
    wire [5:0] s1; wire [5:0] c1;
    // 3 Half Adders
    HA ha0(pp0[0], pp1[0], s1[0], c1[0]);
    HA ha1(pp2[0], pp3[0], s1[1], c1[1]);
    HA ha2(pp4[0], pp5[0], s1[2], c1[2]);
    // 3 Full Adders
    csa csa0(pp6[0], pp7[0], c1[0], s1[3], c1[3]);
    csa csa1(pp6[1], pp7[1], c1[1], s1[4], c1[4]);
    csa csa2(pp6[2], pp7[2], c1[2], s1[5], c1[5]);

    // Implementation Step 3: Stage 2 - Reduction from 6 to 4 rows
    wire [13:0] s2; wire [13:0] c2;
    // 2 Half Adders
    HA ha3(s1[0], s1[1], s2[0], c2[0]);
    HA ha4(s1[2], s1[3], s2[1], c2[1]);
    // 12 Full Adders
    csa csa3(s1[4], s1[5], c2[0], s2[2], c2[2]);
    csa csa4(s1[4], s1[6], c2[1], s2[3], c2[3]);
    csa csa5(s1[5], s1[7], c2[2], s2[4], c2[4]);
    csa csa6(s1[5], s1[8], c2[3], s2[5], c2[5]);
    csa csa7(s1[6], s1[9], c2[4], s2[6], c2[6]);
    csa csa8(s1[6], s1[10], c2[5], s2[7], c2[7]);
    csa csa9(s1[7], s1[11], c2[6], s2[8], c2[8]);
    csa csa10(s1[7], s1[12], c2[7], s2[9], c2[9]);
    csa csa11(s1[8], s1[13], c2[8], s2[10], c2[10]);
    csa csa12(s1[8], s1[14], c2[9], s2[11], c2[11]);
    csa csa13(s1[9], s1[15], c2[10], s2[12], c2[12]);
    csa csa14(s1[9], s1[16], c2[11], s2[13], c2[13]);

    // Implementation Step 4: Stage 3 - Reduction from 4 to 3 rows
    wire [9:0] s3; wire [9:0] c3;
    // 1 Half Adder
    HA ha5(s2[0], s2[1], s3[0], c3[0]);
    // 9 Full Adders
    csa csa15(s2[2], s2[3], c3[0], s3[1], c3[1]);
    csa csa16(s2[4], s2[5], c3[1], s3[2], c3[2]);
    csa csa17(s2[6], s2[7], c3[2], s3[3], c3[3]);
    csa csa18(s2[8], s2[9], c3[3], s3[4], c3[4]);
    csa csa19(s2[10], s2[11], c3[4], s3[5], c3[5]);
    csa csa20(s2[12], s2[13], c3[5], s3[6], c3[6]);
    csa csa21(c2[0], c2[1], c3[6], s3[7], c3[7]);
    csa csa22(c2[2], c2[3], c3[7], s3[8], c3[8]);
    csa csa23(c2[4], c2[5], c3[8], s3[9], c3[9]);

    // Implementation Step 5: Stage 4 - Reduction from 3 to 2 rows
    wire [11:0] s4; wire [11:0] c4;
    // 1 Half Adder
    HA ha6(s3[0], s3[1], s4[0], c4[0]);
    // 11 Full Adders
    csa csa24(s3[2], s3[3], c4[0], s4[1], c4[1]);
    csa csa25(s3[4], s3[5], c4[1], s4[2], c4[2]);
    csa csa26(s3[6], s3[7], c4[2], s4[3], c4[3]);
    csa csa27(s3[8], s3[9], c4[3], s4[4], c4[4]);
    csa csa28(c3[0], c3[1], c4[4], s4[5], c4[5]);
    csa csa29(c3[2], c3[3], c4[5], s4[6], c4[6]);
    csa csa30(c3[4], c3[5], c4[6], s4[7], c4[7]);
    csa csa31(c3[6], c3[7], c4[7], s4[8], c4[8]);
    csa csa32(c3[8], c3[9], c4[8], s4[9], c4[9]);
    csa csa33(c2[6], c2[7], c4[9], s4[10], c4[10]);
    csa csa34(c2[8], c2[9], c4[10], s4[11], c4[11]);

    // Implementation Step 6: Stage 5 - Final reduction from 2 to 1 row
    wire [13:0] c5;
    // 1 Half Adder
    HA ha7(s4[0], s4[1], Y[0], c5[0]);
    // 13 Full Adders
    csa csa35(s4[2], s4[3], c5[0], Y[1], c5[1]);
    csa csa36(s4[4], s4[5], c5[1], Y[2], c5[2]);
    csa csa37(s4[6], s4[7], c5[2], Y[3], c5[3]);
    csa csa38(s4[8], s4[9], c5[3], Y[4], c5[4]);
    csa csa39(s4[10], s4[11], c5[4], Y[5], c5[5]);
    csa csa40(c4[0], c4[1], c5[5], Y[6], c5[6]);
    csa csa41(c4[2], c4[3], c5[6], Y[7], c5[7]);
    csa csa42(c4[4], c4[5], c5[7], Y[8], c5[8]);
    csa csa43(c4[6], c4[7], c5[8], Y[9], c5[9]);
    csa csa44(c4[8], c4[9], c5[9], Y[10], c5[10]);
    csa csa45(c4[10], c4[11], c5[10], Y[11], c5[11]);
    csa csa46(c3[0], c3[1], c5[11], Y[12], c5[12]);
    csa csa47(c3[2], c3[3], c5[12], Y[13], c5[13]);
    assign Y[14] = c5[13];
    assign Y[15] = c5[13];

endmodule