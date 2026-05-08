// Define Half Adder module
module HA(
    input a, b,
    output Sum, Cout
);
    assign Sum = a ^ b;    // Sum = a XOR b
    assign Cout = a & b;   // Carry out = a AND b
endmodule

// Define Carry Save Adder (Full Adder) module
module CSA(
    input A, B, Cin,
    output Y, Cout
);
    assign Y = A ^ B ^ Cin;         // Sum = A XOR B XOR Cin
    assign Cout = (A & B) | (B & Cin) | (Cin & A); // Carry out
endmodule

// Dadda Multiplier Module
module dadda_mult(
    input [7:0] A,
    input [7:0] B,
    output [15:0] Y
);

    // Step 1: Partial Product Generation
    wire [7:0] pp[7:0]; // 8x8 partial product matrix
    genvar i, j;
    generate
        for (i = 0; i < 8; i = i + 1) begin
            for (j = 0; j < 8; j = j + 1) begin
                assign pp[i][j] = A[i] & B[j];
            end
        end
    endgenerate

    // Intermediate wires for each stage
    wire [5:0] s1, c1;  // Stage 1 outputs
    wire [13:0] s2, c2; // Stage 2 outputs
    wire [9:0] s3, c3;  // Stage 3 outputs
    wire [11:0] s4, c4; // Stage 4 outputs
    wire [13:0] s5, c5; // Final stage outputs

    // Step 2: Stage 1 - Reduce from 8 to 6 Rows
    HA ha1_1(pp[0][1], pp[1][0], s1[0], c1[0]);
    HA ha1_2(pp[0][2], pp[1][1], s1[1], c1[1]);
    HA ha1_3(pp[0][3], pp[1][2], s1[2], c1[2]);
    CSA fa1_1(pp[0][4], pp[1][3], pp[2][2], s1[3], c1[3]);
    CSA fa1_2(pp[0][5], pp[1][4], pp[2][3], s1[4], c1[4]);
    CSA fa1_3(pp[0][6], pp[1][5], pp[2][4], s1[5], c1[5]);

    // Step 3: Stage 2 - Reduce from 6 to 4 Rows
    HA ha2_1(c1[0], s1[1], s2[0], c2[0]);
    CSA fa2_1(c1[1], s1[2], pp[2][1], s2[1], c2[1]);
    CSA fa2_2(c1[2], s1[3], pp[3][2], s2[2], c2[2]);
    CSA fa2_3(c1[3], s1[4], pp[3][3], s2[3], c2[3]);
    CSA fa2_4(c1[4], s1[5], pp[3][4], s2[4], c2[4]);
    CSA fa2_5(c1[5], pp[2][5], pp[3][5], s2[5], c2[5]);
    CSA fa2_6(pp[0][7], pp[1][6], pp[2][6], s2[6], c2[6]);
    CSA fa2_7(pp[3][6], pp[4][5], pp[5][4], s2[7], c2[7]);
    CSA fa2_8(pp[4][6], pp[5][5], pp[6][4], s2[8], c2[8]);
    CSA fa2_9(pp[5][6], pp[6][5], pp[7][4], s2[9], c2[9]);
    CSA fa2_10(pp[6][6], pp[7][5], pp[7][6], s2[10], c2[10]);
    CSA fa2_11(pp[7][7], pp[6][7], pp[5][7], s2[11], c2[11]);
    CSA fa2_12(pp[4][7], pp[3][7], pp[2][7], s2[12], c2[12]);
    assign s2[13] = pp[5][3];  // Direct assignment for remaining bit
    assign c2[13] = pp[1][7];  // Direct assignment for remaining bit

    // Step 4: Stage 3 - Reduce from 4 to 3 Rows
    HA ha3_1(c2[0], s2[1], s3[0], c3[0]);
    CSA fa3_1(c2[1], s2[2], pp[2][0], s3[1], c3[1]);
    CSA fa3_2(c2[2], s2[3], pp[3][1], s3[2], c3[2]);
    CSA fa3_3(c2[3], s2[4], pp[4][3], s3[3], c3[3]);
    CSA fa3_4(c2[4], s2[5], pp[5][3], s3[4], c3[4]);
    CSA fa3_5(c2[5], s2[6], pp[6][3], s3[5], c3[5]);
    CSA fa3_6(c2[6], s2[7], pp[7][3], s3[6], c3[6]);
    CSA fa3_7(c2[7], s2[8], pp[6][2], s3[7], c3[7]);
    CSA fa3_8(c2[8], s2[9], pp[5][2], s3[8], c3[8]);
    CSA fa3_9(c2[9], s2[10], pp[4][2], s3[9], c3[9]);

    // Step 5: Stage 4 - Reduce from 3 to 2 Rows
    HA ha4_1(c3[0], s3[1], s4[0], c4[0]);
    CSA fa4_1(c3[1], s3[2], pp[3][0], s4[1], c4[1]);
    CSA fa4_2(c3[2], s3[3], pp[4][1], s4[2], c4[2]);
    CSA fa4_3(c3[3], s3[4], pp[5][1], s4[3], c4[3]);
    CSA fa4_4(c3[4], s3[5], pp[6][1], s4[4], c4[4]);
    CSA fa4_5(c3[5], s3[6], pp[7][1], s4[5], c4[5]);
    CSA fa4_6(c3[6], s3[7], pp[7][2], s4[6], c4[6]);
    CSA fa4_7(c3[7], s3[8], pp[6][0], s4[7], c4[7]);
    CSA fa4_8(c3[8], s3[9], pp[5][0], s4[8], c4[8]);
    CSA fa4_9(c4[0], s4[1], pp[4][0], s4[9], c4[9]);
    CSA fa4_10(c4[1], s4[2], pp[3][4], s4[10], c4[10]);
    CSA fa4_11(c4[2], s4[3], pp[2][3], s4[11], c4[11]);

    // Step 6: Stage 5 - Final Reduction from 2 to 1 Row
    HA ha5_1(c4[3], s4[4], s5[0], c5[0]);
    CSA fa5_1(c4[4], s4[5], pp[7][0], s5[1], c5[1]);
    CSA fa5_2(c4[5], s4[6], pp[6][0], s5[2], c5[2]);
    CSA fa5_3(c4[6], s4[7], pp[5][0], s5[3], c5[3]);
    CSA fa5_4(c4[7], s4[8], pp[4][0], s5[4], c5[4]);
    CSA fa5_5(c4[8], s4[9], pp[3][0], s5[5], c5[5]);
    CSA fa5_6(c4[9], s4[10], pp[2][0], s5[6], c5[6]);
    CSA fa5_7(c4[10], s4[11], pp[1][0], s5[7], c5[7]);
    CSA fa5_8(c5[0], c5[1], pp[0][0], s5[8], c5[8]);
    CSA fa5_9(c5[2], c5[3], pp[3][5], s5[9], c5[9]);
    CSA fa5_10(c5[4], c5[5], pp[2][5], s5[10], c5[10]);
    CSA fa5_11(c5[6], c5[7], pp[1][4], s5[11], c5[11]);
    CSA fa5_12(c5[8], c5[9], pp[0][3], s5[12], c5[12]);
    CSA fa5_13(c5[10], c5[11], pp[3][4], s5[13], c5[13]);

    // Step 7: Final Output Formation
    assign Y[0] = pp[0][0]; // LSB directly from first partial product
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
    assign Y[15] = c5[13]; // Correctly calculate MSB (Y[15]) from the final carry
endmodule