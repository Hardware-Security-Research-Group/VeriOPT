// Step 8: Instantiate Half Adder (HA) and Carry Save Adder (CSA) modules
module HA(
    input a, b,
    output Sum, Cout
);
    assign Sum = a ^ b;
    assign Cout = a & b;
endmodule

module csa(
    input A, B, Cin,
    output Y, Cout
);
    assign Y = A ^ B ^ Cin;
    assign Cout = (A & B) | (A & Cin) | (B & Cin);
endmodule

// Step 1: Partial Product Generation
module dadda_mult(
    input [7:0] A,
    input [7:0] B,
    output [15:0] Y
);
    // Generate 64 partial products using bitwise AND operations
    wire [63:0] pp;

    // Step 1: Generate partial products
    genvar i;
    generate
        for (i = 0; i < 64; i++) begin
            assign pp[i] = A[i / 8] & B[i % 8];
        end
    endgenerate

    // Step 2-6: Reduction stages
    wire [5:0] s1;
    wire [5:0] c1;
    wire [13:0] s2;
    wire [13:0] c2;
    wire [9:0] s3;
    wire [9:0] c3;
    wire [11:0] s4;
    wire [11:0] c4;
    wire [13:0] c5;

    // Step 2: Stage 1 Reduction (8 to 6 rows)
    HA ha1_1(pp[0], pp[1], s1[0], c1[0]);
    HA ha1_2(pp[2], pp[3], s1[1], c1[1]);
    HA ha1_3(pp[4], pp[5], s1[2], c1[2]);
    csa csa1_1(pp[6], pp[7], c1[0], s1[3], c1[3]);
    csa csa1_2(c1[1], c1[2], c1[0], s1[4], c1[4]);
    csa csa1_3(c1[3], c1[4], c1[1], s1[5], c1[5]);

    // Step 3: Stage 2 Reduction (6 to 4 rows)
    HA ha2_1(s1[0], s1[1], s2[0], c2[0]);
    HA ha2_2(s1[2], s1[3], s2[1], c2[1]);
    csa csa2_1(s1[4], s1[5], c2[0], s2[2], c2[2]);
    csa csa2_2(c1[0], c1[1], c2[1], s2[3], c2[3]);
    csa csa2_3(c1[2], c1[3], c2[2], s2[4], c2[4]);
    csa csa2_4(c1[4], c1[5], c2[3], s2[5], c2[5]);
    csa csa2_5(c2[0], c2[1], c2[2], s2[6], c2[6]);
    csa csa2_6(c2[3], c2[4], c2[5], s2[7], c2[7]);
    csa csa2_7(c2[2], c2[5], c2[6], s2[8], c2[8]);
    csa csa2_8(c2[1], c2[4], c2[7], s2[9], c2[9]);
    csa csa2_9(c2[0], c2[3], c2[8], s2[10], c2[10]);
    csa csa2_10(c2[6], c2[9], c2[8], s2[11], c2[11]);
    csa csa2_11(c2[5], c2[10], c2[9], s2[12], c2[12]);
    csa csa2_12(c2[4], c2[11], c2[10], s2[13], c2[13]);

    // Step 4: Stage 3 Reduction (4 to 3 rows)
    HA ha3_1(s2[0], s2[1], s3[0], c3[0]);
    csa csa3_1(s2[2], s2[3], c3[0], s3[1], c3[1]);
    csa csa3_2(c2[0], c2[1], c3[1], s3[2], c3[2]);
    csa csa3_3(c2[2], c2[3], c3[2], s3[3], c3[3]);
    csa csa3_4(c2[4], c2[5], c3[3], s3[4], c3[4]);
    csa csa3_5(c2[6], c2[7], c3[4], s3[5], c3[5]);
    csa csa3_6(c2[8], c2[9], c3[5], s3[6], c3[6]);
    csa csa3_7(c2[10], c2[11], c3[6], s3[7], c3[7]);
    csa csa3_8(c2[12], c2[13], c3[7], s3[8], c3[8]);
    csa csa3_9(c3[0], c3[1], c3[2], s3[9], c3[9]);

    // Step 5: Stage 4 Reduction (3 to 2 rows)
    HA ha4_1(s3[0], s3[1], s4[0], c4[0]);
    csa csa4_1(s3[2], s3[3], c4[0], s4[1], c4[1]);
    csa csa4_2(c3[0], c3[1], c4[1], s4[2], c4[2]);
    csa csa4_3(c3[2], c3[3], c4[2], s4[3], c4[3]);
    csa csa4_4(c3[4], c3[5], c4[3], s4[4], c4[4]);
    csa csa4_5(c3[6], c3[7], c4[4], s4[5], c4[5]);
    csa csa4_6(c3[8], c3[9], c4[5], s4[6], c4[6]);
    csa csa4_7(c4[0], c4[1], c4[2], s4[7], c4[7]);
    csa csa4_8(c4[3], c4[4], c4[5], s4[8], c4[8]);
    csa csa4_9(c4[6], c4[7], c4[8], s4[9], c4[9]);
    csa csa4_10(c4[2], c4[5], c4[6], s4[10], c4[10]);
    csa csa4_11(c4[1], c4[4], c4[7], s4[11], c4[11]);

    // Step 6: Stage 5 Reduction (2 to 1 row)
    HA ha5_1(s4[0], s4[1], Y[0], c5[0]);
    csa csa5_1(s4[2], s4[3], c5[0], Y[1], c5[1]);
    csa csa5_2(c4[0], c4[1], c5[1], Y[2], c5[2]);
    csa csa5_3(c4[2], c4[3], c5[2], Y[3], c5[3]);
    csa csa5_4(c4[4], c4[5], c5[3], Y[4], c5[4]);
    csa csa5_5(c4[6], c4[7], c5[4], Y[5], c5[5]);
    csa csa5_6(c4[8], c4[9], c5[5], Y[6], c5[6]);
    csa csa5_7(c4[10], c4[11], c5[6], Y[7], c5[7]);
    csa csa5_8(c5[0], c5[1], c5[2], Y[8], c5[8]);
    csa csa5_9(c5[3], c5[4], c5[5], Y[9], c5[9]);
    csa csa5_10(c5[6], c5[7], c5[8], Y[10], c5[10]);
    csa csa5_11(c5[2], c5[5], c5[6], Y[11], c5[11]);
    csa csa5_12(c5[1], c5[4], c5[7], Y[12], c5[12]);
    csa csa5_13(c5[9], c5[10], c5[11], Y[13], c5[13]);

    // Step 7: Final Output Formation
    assign Y[14] = c5[12];
    assign Y[15] = c5[13];

endmodule