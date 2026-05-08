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

    // Step 2: Stage 1 Reduction (8 to 6 rows)
    // Implement 3 half adders (HAs) and 3 full adders (FAs)
    wire [5:0] s1;
    wire [5:0] c1;
    HA ha1(pp0[0], pp1[0], s1[0], c1[0]);
    HA ha2(pp2[0], pp3[0], s1[1], c1[1]);
    HA ha3(pp4[0], pp5[0], s1[2], c1[2]);
    csa csa1(pp0[1], pp1[1], c1[0], s1[3], c1[3]);
    csa csa2(pp2[1], pp3[1], c1[1], s1[4], c1[4]);
    csa csa3(pp4[1], pp5[1], c1[2], s1[5], c1[5]);

    // Step 3: Stage 2 Reduction (6 to 4 rows)
    // Implement 2 half adders (HAs) and 12 full adders (FAs)
    wire [13:0] s2;
    wire [13:0] c2;
    HA ha4(s1[0], s1[1], s2[0], c2[0]);
    HA ha5(s1[2], s1[3], s2[1], c2[1]);
    csa csa4(s1[4], s1[5], c2[0], s2[2], c2[2]);
    csa csa5(s1[4], s1[5], c2[1], s2[3], c2[3]);
    csa csa6(pp6[0], pp7[0], c1[3], s2[4], c2[4]);
    csa csa7(pp6[1], pp7[1], c1[4], s2[5], c2[5]);
    csa csa8(pp6[2], pp7[2], c1[5], s2[6], c2[6]);
    csa csa9(pp6[3], pp7[3], c2[2], s2[7], c2[7]);
    csa csa10(pp6[4], pp7[4], c2[3], s2[8], c2[8]);
    csa csa11(pp6[5], pp7[5], c2[4], s2[9], c2[9]);
    csa csa12(pp6[6], pp7[6], c2[5], s2[10], c2[10]);
    csa csa13(pp6[7], pp7[7], c2[6], s2[11], c2[11]);
    csa csa14(c1[3], c1[4], c2[7], s2[12], c2[12]);
    csa csa15(c1[4], c1[5], c2[8], s2[13], c2[13]);

    // Step 4: Stage 3 Reduction (4 to 3 rows)
    // Implement 1 half adder (HA) and 9 full adders (FAs)
    wire [9:0] s3;
    wire [9:0] c3;
    HA ha6(s2[0], s2[1], s3[0], c3[0]);
    csa csa16(s2[2], s2[3], c2[0], s3[1], c3[1]);
    csa csa17(s2[4], s2[5], c2[1], s3[2], c3[2]);
    csa csa18(s2[6], s2[7], c2[2], s3[3], c3[3]);
    csa csa19(s2[8], s2[9], c2[3], s3[4], c3[4]);
    csa csa20(s2[10], s2[11], c2[4], s3[5], c3[5]);
    csa csa21(s2[12], s2[13], c2[5], s3[6], c3[6]);
    csa csa22(c2[2], c2[3], c3[1], s3[7], c3[7]);
    csa csa23(c2[3], c2[4], c3[2], s3[8], c3[8]);
    csa csa24(c2[4], c2[5], c3[3], s3[9], c3[9]);

    // Step 5: Stage 4 Reduction (3 to 2 rows)
    // Implement 1 half adder (HA) and 11 full adders (FAs)
    wire [11:0] s4;
    wire [11:0] c4;
    HA ha7(s3[0], s3[1], s4[0], c4[0]);
    csa csa25(s3[2], s3[3], c3[0], s4[1], c4[1]);
    csa csa26(s3[4], s3[5], c3[1], s4[2], c4[2]);
    csa csa27(s3[6], s3[7], c3[2], s4[3], c4[3]);
    csa csa28(s3[8], s3[9], c3[3], s4[4], c4[4]);
    csa csa29(c3[1], c3[2], c4[1], s4[5], c4[5]);
    csa csa30(c3[2], c3[3], c4[2], s4[6], c4[6]);
    csa csa31(c3[3], c3[4], c4[3], s4[7], c4[7]);
    csa csa32(c3[4], c3[5], c4[4], s4[8], c4[8]);
    csa csa33(c3[5], c3[6], c4[5], s4[9], c4[9]);
    csa csa34(c3[6], c3[7], c4[6], s4[10], c4[10]);
    csa csa35(c3[7], c3[8], c4[7], s4[11], c4[11]);

    // Step 6: Stage 5 Reduction (2 to 1 row)
    // Implement 1 half adder (HA) and 13 full adders (FAs)
    // FIX: Increased the width of c5 to 15 bits
    wire [14:0] c5;
    HA ha8(s4[0], s4[1], Y[0], c5[0]);
    csa csa36(s4[2], s4[3], c4[0], Y[1], c5[1]);
    csa csa37(s4[4], s4[5], c4[1], Y[2], c5[2]);
    csa csa38(s4[6], s4[7], c4[2], Y[3], c5[3]);
    csa csa39(s4[8], s4[9], c4[3], Y[4], c5[4]);
    csa csa40(s4[10], s4[11], c4[4], Y[5], c5[5]);
    csa csa41(c4[1], c4[2], c5[1], Y[6], c5[6]);
    csa csa42(c4[2], c4[3], c5[2], Y[7], c5[7]);
    csa csa43(c4[3], c4[4], c5[3], Y[8], c5[8]);
    csa csa44(c4[4], c4[5], c5[4], Y[9], c5[9]);
    csa csa45(c4[5], c4[6], c5[5], Y[10], c5[10]);
    csa csa46(c4[6], c4[7], c5[6], Y[11], c5[11]);
    csa csa47(c4[7], c4[8], c5[7], Y[12], c5[12]);
    csa csa48(c4[8], c4[9], c5[8], Y[13], c5[13]);
    // FIX: Changed c5[14] to a valid index
    csa csa49(c4[9], c4[10], c5[9], Y[14], c5[14]);
    // FIX: Assigning a value to bit 14 of c5
    assign c5[14] = 1'b0;
    // FIX: Assigning the MSB (Y[15]) from the final carry
    assign Y[15] = c5[13];

endmodule