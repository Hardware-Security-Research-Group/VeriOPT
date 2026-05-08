// Half Adder Module
module HA(
    input a, b,
    output Sum, Cout
);
    // Sum and carry-out for half adder
    assign Sum = a ^ b;
    assign Cout = a & b;
endmodule

// Carry Save Adder Module
module csa(
    input A, B, Cin,
    output Y, Cout
);
    // Sum and carry-out for full adder
    assign Y = A ^ B ^ Cin;
    assign Cout = (A & B) | (B & Cin) | (A & Cin);
endmodule

// Dadda Multiplier Module
module dadda_mult(
    input [7:0] A,
    input [7:0] B,
    output [15:0] Y
);

    // Step 1: Partial Product Generation
    wire [7:0] pp[7:0]; // Partial products
    genvar i, j;
    generate
        for (i = 0; i < 8; i = i + 1) begin: pp_generation
            for (j = 0; j < 8; j = j + 1) begin: pp_bits
                assign pp[i][j] = A[i] & B[j];
            end
        end
    endgenerate

    // Step 2: Stage 1 - Reduce from 8 to 6 Rows
    wire [5:0] s1, c1;
    HA HA1_0(pp[0][1], pp[1][0], s1[0], c1[0]);
    HA HA1_1(pp[0][2], pp[1][1], s1[1], c1[1]);
    HA HA1_2(pp[0][3], pp[1][2], s1[2], c1[2]);
    csa CSA1_0(pp[0][4], pp[1][3], pp[2][2], s1[3], c1[3]);
    csa CSA1_1(pp[0][5], pp[1][4], pp[2][3], s1[4], c1[4]);
    csa CSA1_2(pp[0][6], pp[1][5], pp[2][4], s1[5], c1[5]);

    // Step 3: Stage 2 - Reduce from 6 to 4 Rows
    wire [13:0] s2, c2;
    HA HA2_0(s1[0], pp[2][0], s2[0], c2[0]);
    HA HA2_1(s1[1], pp[3][0], s2[1], c2[1]);
    csa CSA2_0(s1[2], c1[0], pp[2][1], s2[2], c2[2]);
    csa CSA2_1(s1[3], c1[1], c2[0], s2[3], c2[3]);
    csa CSA2_2(s1[4], c1[2], c2[1], s2[4], c2[4]);
    csa CSA2_3(s1[5], c1[3], c2[2], s2[5], c2[5]);
    csa CSA2_4(pp[0][7], pp[1][6], pp[2][5], s2[6], c2[6]);
    csa CSA2_5(pp[1][7], pp[2][6], pp[3][5], s2[7], c2[7]);
    csa CSA2_6(pp[3][1], pp[4][0], pp[5][0], s2[8], c2[8]);
    csa CSA2_7(pp[3][2], pp[4][1], pp[5][1], s2[9], c2[9]);
    csa CSA2_8(pp[3][3], pp[4][2], pp[5][2], s2[10], c2[10]);
    csa CSA2_9(pp[3][4], pp[4][3], pp[5][3], s2[11], c2[11]);
    csa CSA2_10(pp[3][5], pp[4][4], pp[5][4], s2[12], c2[12]);
    csa CSA2_11(pp[3][6], pp[4][5], pp[5][5], s2[13], c2[13]);

    // Step 4: Stage 3 - Reduce from 4 to 3 Rows
    wire [9:0] s3, c3;
    HA HA3_0(s2[0], c2[0], s3[0], c3[0]);
    csa CSA3_0(s2[1], c2[1], c1[4], s3[1], c3[1]);
    csa CSA3_1(s2[2], c2[2], c1[5], s3[2], c3[2]);
    csa CSA3_2(s2[3], c2[3], pp[3][0], s3[3], c3[3]);
    csa CSA3_3(s2[4], c2[4], pp[4][0], s3[4], c3[4]);
    csa CSA3_4(s2[5], c2[5], c1[6], s3[5], c3[5]);
    csa CSA3_5(s2[6], c2[6], c1[7], s3[6], c3[6]);
    csa CSA3_6(s2[7], c2[7], c1[8], s3[7], c3[7]);
    csa CSA3_7(s2[8], c2[8], c1[9], s3[8], c3[8]);
    csa CSA3_8(s2[9], c2[9], c1[10], s3[9], c3[9]);

    // Step 5: Stage 4 - Reduce from 3 to 2 Rows
    wire [11:0] s4, c4;
    HA HA4_0(s3[0], c3[0], s4[0], c4[0]);
    csa CSA4_0(s3[1], c3[1], c2[3], s4[1], c4[1]);
    csa CSA4_1(s3[2], c3[2], c2[4], s4[2], c4[2]);
    csa CSA4_2(s3[3], c3[3], c2[5], s4[3], c4[3]);
    csa CSA4_3(s3[4], c3[4], c2[6], s4[4], c4[4]);
    csa CSA4_4(s3[5], c3[5], c2[7], s4[5], c4[5]);
    csa CSA4_5(s3[6], c3[6], c2[8], s4[6], c4[6]);
    csa CSA4_6(s3[7], c3[7], c2[9], s4[7], c4[7]);
    csa CSA4_7(s3[8], c3[8], c2[10], s4[8], c4[8]);
    csa CSA4_8(s3[9], c3[9], c2[11], s4[9], c4[9]);
    csa CSA4_9(s2[10], c2[12], c3[10], s4[10], c4[10]);
    csa CSA4_10(s2[11], c2[13], c3[11], s4[11], c4[11]);

    // Step 6: Stage 5 - Final Reduction from 2 to 1 Row
    wire [13:0] c5, s5;
    HA HA5_0(s4[0], c4[0], s5[0], c5[0]); // Corrected connection
    csa CSA5_0(s4[1], c4[1], c4[0], s5[1], c5[1]);
    csa CSA5_1(s4[2], c4[2], c4[1], s5[2], c5[2]);
    csa CSA5_2(s4[3], c4[3], c4[2], s5[3], c5[3]);
    csa CSA5_3(s4[4], c4[4], c4[3], s5[4], c5[4]);
    csa CSA5_4(s4[5], c4[5], c4[4], s5[5], c5[5]);
    csa CSA5_5(s4[6], c4[6], c4[5], s5[6], c5[6]);
    csa CSA5_6(s4[7], c4[7], c4[6], s5[7], c5[7]);
    csa CSA5_7(s4[8], c4[8], c4[7], s5[8], c5[8]);
    csa CSA5_8(s4[9], c4[9], c4[8], s5[9], c5[9]);
    csa CSA5_9(s4[10], c4[10], c4[9], s5[10], c5[10]);
    csa CSA5_10(s4[11], c4[11], c4[10], s5[11], c5[11]);
    csa CSA5_11(c4[11], s5[11], c4[12], s5[12], c5[12]);
    csa CSA5_12(c4[12], c5[12], c4[13], s5[13], c5[13]);  // Corrected connection

    // Step 7: Final Output Formation
    assign Y[0] = pp[0][0];
    assign Y[1] = s5[0];
    assign Y[2] = s5[1];
    assign Y[3] = s5[2];
    assign Y[4] = s5[3];
    assign Y[5] = s5[4];
    assign Y[6] = s5[5];
    assign Y[7] = s5[6];
    assign Y[8] = s5[7];
    assign Y[9] = s5[8];
    assign Y[10] = s5[9];
    assign Y[11] = s5[10];
    assign Y[12] = s5[11];
    assign Y[13] = s5[12];
    assign Y[14] = s5[13];
    assign Y[15] = c5[13];  // Ensure this is correctly connected

endmodule