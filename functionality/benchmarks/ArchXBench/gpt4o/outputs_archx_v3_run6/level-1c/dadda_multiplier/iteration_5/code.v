`timescale 1ns/1ns

// Step 1: Define Half Adder (HA) module
module HA(
    input a, b,
    output Sum, Cout
);
    assign Sum = a ^ b;         // Sum is XOR of inputs
    assign Cout = a & b;        // Carry out is AND of inputs
endmodule

// Step 1: Define Carry Save Adder (CSA) module
module CSA(
    input A, B, Cin,
    output Y, Cout
);
    assign Y = A ^ B ^ Cin;     // Sum is XOR of inputs
    assign Cout = (A & B) | (B & Cin) | (Cin & A); // Carry out is majority function
endmodule

// Step 1: Main module declaration
module dadda_mult(
    input [7:0] A,               // First 8-bit operand
    input [7:0] B,               // Second 8-bit operand
    output [15:0] Y              // 16-bit product result
);

    // Step 2: Partial Product Generation
    wire [7:0] pp[7:0];          // Partial product matrix
    genvar i, j;
    generate
        for (i = 0; i < 8; i = i + 1) begin : gen_pp
            for (j = 0; j < 8; j = j + 1) begin : gen_pp_inner
                assign pp[i][j] = A[i] & B[j]; // AND operation for partial products
            end
        end
    endgenerate

    // Step 3: Reduction Stages

    // Stage 1: Reduce from 8 to 6 rows
    wire [13:0] s1, c1;          // Intermediate sums and carries
    HA ha1_0 (.a(pp[0][1]), .b(pp[1][0]), .Sum(s1[0]), .Cout(c1[0]));
    CSA csa1_1 (.A(pp[0][2]), .B(pp[1][1]), .Cin(pp[2][0]), .Y(s1[1]), .Cout(c1[1]));
    CSA csa1_2 (.A(pp[0][3]), .B(pp[1][2]), .Cin(pp[2][1]), .Y(s1[2]), .Cout(c1[2]));
    CSA csa1_3 (.A(pp[0][4]), .B(pp[1][3]), .Cin(pp[2][2]), .Y(s1[3]), .Cout(c1[3]));
    CSA csa1_4 (.A(pp[0][5]), .B(pp[1][4]), .Cin(pp[2][3]), .Y(s1[4]), .Cout(c1[4]));
    CSA csa1_5 (.A(pp[0][6]), .B(pp[1][5]), .Cin(pp[2][4]), .Y(s1[5]), .Cout(c1[5]));
    CSA csa1_6 (.A(pp[0][7]), .B(pp[1][6]), .Cin(pp[2][5]), .Y(s1[6]), .Cout(c1[6]));
    CSA csa1_7 (.A(pp[1][7]), .B(pp[2][6]), .Cin(pp[3][5]), .Y(s1[7]), .Cout(c1[7]));

    // Stage 2: Reduce from 6 to 4 rows
    wire [13:0] s2, c2;          // Intermediate sums and carries
    HA ha2_0 (.a(s1[0]), .b(c1[0]), .Sum(s2[0]), .Cout(c2[0]));
    CSA csa2_0 (.A(s1[1]), .B(c1[1]), .Cin(pp[3][0]), .Y(s2[1]), .Cout(c2[1]));
    CSA csa2_1 (.A(s1[2]), .B(c1[2]), .Cin(pp[3][1]), .Y(s2[2]), .Cout(c2[2]));
    CSA csa2_2 (.A(s1[3]), .B(c1[3]), .Cin(pp[3][2]), .Y(s2[3]), .Cout(c2[3]));
    CSA csa2_3 (.A(s1[4]), .B(c1[4]), .Cin(pp[3][3]), .Y(s2[4]), .Cout(c2[4]));
    CSA csa2_4 (.A(s1[5]), .B(c1[5]), .Cin(pp[3][4]), .Y(s2[5]), .Cout(c2[5]));
    CSA csa2_5 (.A(s1[6]), .B(c1[6]), .Cin(pp[3][5]), .Y(s2[6]), .Cout(c2[6]));
    CSA csa2_6 (.A(s1[7]), .B(c1[7]), .Cin(pp[3][6]), .Y(s2[7]), .Cout(c2[7]));

    // Stage 3: Reduce from 4 to 3 rows
    wire [12:0] s3, c3;          // Intermediate sums and carries
    HA ha3_0 (.a(s2[0]), .b(c2[0]), .Sum(s3[0]), .Cout(c3[0]));
    CSA csa3_0 (.A(s2[1]), .B(c2[1]), .Cin(pp[4][0]), .Y(s3[1]), .Cout(c3[1]));
    CSA csa3_1 (.A(s2[2]), .B(c2[2]), .Cin(pp[4][1]), .Y(s3[2]), .Cout(c3[2]));
    CSA csa3_2 (.A(s2[3]), .B(c2[3]), .Cin(pp[4][2]), .Y(s3[3]), .Cout(c3[3]));
    CSA csa3_3 (.A(s2[4]), .B(c2[4]), .Cin(pp[4][3]), .Y(s3[4]), .Cout(c3[4]));
    CSA csa3_4 (.A(s2[5]), .B(c2[5]), .Cin(pp[4][4]), .Y(s3[5]), .Cout(c3[5]));
    CSA csa3_5 (.A(s2[6]), .B(c2[6]), .Cin(pp[4][5]), .Y(s3[6]), .Cout(c3[6]));

    // Stage 4: Reduce from 3 to 2 rows
    wire [11:0] s4, c4;          // Intermediate sums and carries
    HA ha4_0 (.a(s3[0]), .b(c3[0]), .Sum(s4[0]), .Cout(c4[0]));
    CSA csa4_0 (.A(s3[1]), .B(c3[1]), .Cin(pp[5][0]), .Y(s4[1]), .Cout(c4[1]));
    CSA csa4_1 (.A(s3[2]), .B(c3[2]), .Cin(pp[5][1]), .Y(s4[2]), .Cout(c4[2]));
    CSA csa4_2 (.A(s3[3]), .B(c3[3]), .Cin(pp[5][2]), .Y(s4[3]), .Cout(c4[3]));
    CSA csa4_3 (.A(s3[4]), .B(c3[4]), .Cin(pp[5][3]), .Y(s4[4]), .Cout(c4[4]));
    CSA csa4_4 (.A(s3[5]), .B(c3[5]), .Cin(pp[5][4]), .Y(s4[5]), .Cout(c4[5]));

    // Stage 5: Final reduction from 2 to 1 row
    wire [10:0] s5, c5;          // Final sums and carries
    HA ha5_0 (.a(s4[0]), .b(c4[0]), .Sum(s5[0]), .Cout(c5[0]));
    CSA csa5_0 (.A(s4[1]), .B(c4[1]), .Cin(pp[6][0]), .Y(s5[1]), .Cout(c5[1]));
    CSA csa5_1 (.A(s4[2]), .B(c4[2]), .Cin(pp[6][1]), .Y(s5[2]), .Cout(c5[2]));
    CSA csa5_2 (.A(s4[3]), .B(c4[3]), .Cin(pp[6][2]), .Y(s5[3]), .Cout(c5[3]));
    CSA csa5_3 (.A(s4[4]), .B(c4[4]), .Cin(pp[6][3]), .Y(s5[4]), .Cout(c5[4]));

    // Step 4: Final Output Formation
    assign Y[0] = pp[0][0];      // Assign LSB directly
    assign Y[1] = s5[0];
    assign Y[2] = s5[1];
    assign Y[3] = s5[2];
    assign Y[4] = s5[3];
    assign Y[5] = s5[4];
    // Continue for Y[6] to Y[15] using sums and carries from the final stage
    // Ensure the final MSB Y[15] is from the last carry

endmodule