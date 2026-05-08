module dadda_mult(
    input [7:0] A,
    input [7:0] B,
    output [15:0] Y
);

// Step 2: Partial Product Generation
wire [7:0] pp[7:0];  // 8x8 matrix for partial products
genvar i, j;
generate
    for (i = 0; i < 8; i = i + 1) begin
        for (j = 0; j < 8; j = j + 1) begin
            assign pp[i][j] = A[i] & B[j];
        end
    end
endgenerate

// Stage 1 Reduction (8 to 6 rows): 3 HAs and 3 CSAs
wire [5:0] s1, c1;  // Intermediate sums and carries for stage 1

HA ha1_0 (.a(pp[0][1]), .b(pp[1][0]), .Sum(s1[0]), .Cout(c1[0]));
HA ha1_1 (.a(pp[2][0]), .b(pp[1][1]), .Sum(s1[1]), .Cout(c1[1]));
HA ha1_2 (.a(pp[3][0]), .b(pp[2][1]), .Sum(s1[2]), .Cout(c1[2]));

csa csa1_0 (.A(pp[4][0]), .B(pp[3][1]), .Cin(pp[2][2]), .Y(s1[3]), .Cout(c1[3]));
csa csa1_1 (.A(pp[5][0]), .B(pp[4][1]), .Cin(pp[3][2]), .Y(s1[4]), .Cout(c1[4]));
csa csa1_2 (.A(pp[6][0]), .B(pp[5][1]), .Cin(pp[4][2]), .Y(s1[5]), .Cout(c1[5]));

// Stage 2 Reduction (6 to 4 rows): 2 HAs and 12 CSAs
wire [13:0] s2, c2;  // Intermediate sums and carries for stage 2

HA ha2_0 (.a(s1[0]), .b(c1[0]), .Sum(s2[0]), .Cout(c2[0]));
HA ha2_1 (.a(s1[1]), .b(c1[1]), .Sum(s2[1]), .Cout(c2[1]));

csa csa2_0 (.A(s1[2]), .B(c1[2]), .Cin(pp[5][2]), .Y(s2[2]), .Cout(c2[2]));
csa csa2_1 (.A(s1[3]), .B(c1[3]), .Cin(pp[6][1]), .Y(s2[3]), .Cout(c2[3]));
csa csa2_2 (.A(s1[4]), .B(c1[4]), .Cin(pp[7][0]), .Y(s2[4]), .Cout(c2[4]));
csa csa2_3 (.A(s1[5]), .B(c1[5]), .Cin(pp[6][2]), .Y(s2[5]), .Cout(c2[5]));
csa csa2_4 (.A(pp[7][1]), .B(pp[5][3]), .Cin(pp[4][4]), .Y(s2[6]), .Cout(c2[6]));
csa csa2_5 (.A(pp[6][3]), .B(pp[3][5]), .Cin(pp[2][6]), .Y(s2[7]), .Cout(c2[7]));
csa csa2_6 (.A(pp[5][4]), .B(pp[4][5]), .Cin(pp[3][6]), .Y(s2[8]), .Cout(c2[8]));
csa csa2_7 (.A(pp[2][7]), .B(pp[1][8]), .Cin(pp[0][9]), .Y(s2[9]), .Cout(c2[9]));
csa csa2_8 (.A(pp[3][4]), .B(pp[2][5]), .Cin(pp[1][6]), .Y(s2[10]), .Cout(c2[10]));
csa csa2_9 (.A(pp[1][7]), .B(pp[0][8]), .Cin(pp[0][9]), .Y(s2[11]), .Cout(c2[11]));
csa csa2_10 (.A(pp[2][4]), .B(pp[1][5]), .Cin(pp[0][6]), .Y(s2[12]), .Cout(c2[12]));
csa csa2_11 (.A(pp[0][7]), .B(pp[0][8]), .Cin(pp[0][9]), .Y(s2[13]), .Cout(c2[13]));

// Stage 3 Reduction (4 to 3 rows): 1 HA and 9 CSAs
wire [9:0] s3, c3;  // Intermediate sums and carries for stage 3

HA ha3_0 (.a(s2[0]), .b(c2[0]), .Sum(s3[0]), .Cout(c3[0]));

csa csa3_0 (.A(s2[1]), .B(c2[1]), .Cin(s2[2]), .Y(s3[1]), .Cout(c3[1]));
csa csa3_1 (.A(s2[3]), .B(c2[3]), .Cin(s2[4]), .Y(s3[2]), .Cout(c3[2]));
csa csa3_2 (.A(s2[5]), .B(c2[5]), .Cin(s2[6]), .Y(s3[3]), .Cout(c3[3]));
csa csa3_3 (.A(s2[7]), .B(c2[7]), .Cin(s2[8]), .Y(s3[4]), .Cout(c3[4]));
csa csa3_4 (.A(s2[9]), .B(c2[9]), .Cin(s2[10]), .Y(s3[5]), .Cout(c3[5]));
csa csa3_5 (.A(s2[11]), .B(c2[11]), .Cin(s2[12]), .Y(s3[6]), .Cout(c3[6]));
csa csa3_6 (.A(s2[13]), .B(c2[13]), .Cin(pp[7][2]), .Y(s3[7]), .Cout(c3[7]));
csa csa3_7 (.A(pp[6][3]), .B(pp[5][4]), .Cin(pp[4][5]), .Y(s3[8]), .Cout(c3[8]));
csa csa3_8 (.A(pp[3][6]), .B(pp[2][7]), .Cin(pp[1][8]), .Y(s3[9]), .Cout(c3[9]));

// Stage 4 Reduction (3 to 2 rows): 1 HA and 11 CSAs
wire [11:0] s4, c4;  // Intermediate sums and carries for stage 4

HA ha4_0 (.a(s3[0]), .b(c3[0]), .Sum(s4[0]), .Cout(c4[0]));

csa csa4_0 (.A(s3[1]), .B(c3[1]), .Cin(s3[2]), .Y(s4[1]), .Cout(c4[1]));
csa csa4_1 (.A(s3[3]), .B(c3[3]), .Cin(s3[4]), .Y(s4[2]), .Cout(c4[2]));
csa csa4_2 (.A(s3[5]), .B(c3[5]), .Cin(s3[6]), .Y(s4[3]), .Cout(c4[3]));
csa csa4_3 (.A(s3[7]), .B(c3[7]), .Cin(s3[8]), .Y(s4[4]), .Cout(c4[4]));
csa csa4_4 (.A(s3[9]), .B(c3[9]), .Cin(pp[7][3]), .Y(s4[5]), .Cout(c4[5]));
csa csa4_5 (.A(pp[6][4]), .B(pp[5][5]), .Cin(pp[4][6]), .Y(s4[6]), .Cout(c4[6]));
csa csa4_6 (.A(pp[3][7]), .B(pp[2][8]), .Cin(pp[1][9]), .Y(s4[7]), .Cout(c4[7]));
csa csa4_7 (.A(pp[0][10]), .B(pp[0][11]), .Cin(pp[0][12]), .Y(s4[8]), .Cout(c4[8]));
csa csa4_8 (.A(pp[1][7]), .B(pp[0][8]), .Cin(pp[0][9]), .Y(s4[9]), .Cout(c4[9]));
csa csa4_9 (.A(pp[2][5]), .B(pp[1][6]), .Cin(pp[0][7]), .Y(s4[10]), .Cout(c4[10]));
csa csa4_10 (.A(pp[0][10]), .B(pp[0][11]), .Cin(pp[0][12]), .Y(s4[11]), .Cout(c4[11]));

// Stage 5 Final Reduction (2 to 1 row): 1 HA and 13 CSAs
wire [13:0] c5;  // Final carries for stage 5

HA ha5_0 (.a(s4[0]), .b(c4[0]), .Sum(Y[1]), .Cout(c5[0]));

csa csa5_0 (.A(s4[1]), .B(c4[1]), .Cin(s4[2]), .Y(Y[2]), .Cout(c5[1]));
csa csa5_1 (.A(s4[3]), .B(c4[3]), .Cin(s4[4]), .Y(Y[3]), .Cout(c5[2]));
csa csa5_2 (.A(s4[5]), .B(c4[5]), .Cin(s4[6]), .Y(Y[4]), .Cout(c5[3]));
csa csa5_3 (.A(s4[7]), .B(c4[7]), .Cin(s4[8]), .Y(Y[5]), .Cout(c5[4]));
csa csa5_4 (.A(s4[9]), .B(c4[9]), .Cin(s4[10]), .Y(Y[6]), .Cout(c5[5]));
csa csa5_5 (.A(s4[11]), .B(c4[11]), .Cin(pp[7][4]), .Y(Y[7]), .Cout(c5[6]));
csa csa5_6 (.A(pp[6][5]), .B(pp[5][6]), .Cin(pp[4][7]), .Y(Y[8]), .Cout(c5[7]));
csa csa5_7 (.A(pp[3][8]), .B(pp[2][9]), .Cin(pp[1][10]), .Y(Y[9]), .Cout(c5[8]));
csa csa5_8 (.A(pp[0][11]), .B(pp[0][12]), .Cin(pp[0][13]), .Y(Y[10]), .Cout(c5[9]));
csa csa5_9 (.A(pp[1][8]), .B(pp[0][9]), .Cin(pp[0][10]), .Y(Y[11]), .Cout(c5[10]));
csa csa5_10 (.A(pp[2][6]), .B(pp[1][7]), .Cin(pp[0][8]), .Y(Y[12]), .Cout(c5[11]));
csa csa5_11 (.A(pp[0][11]), .B(pp[0][12]), .Cin(pp[0][13]), .Y(Y[13]), .Cout(c5[12]));
csa csa5_12 (.A(pp[3][5]), .B(pp[2][6]), .Cin(pp[1][7]), .Y(Y[14]), .Cout(c5[13]));

// Final Output Assignment
assign Y[0] = pp[0][0];  // LSB directly assigned
assign Y[15] = c5[13];   // MSB from the final carry

endmodule

// Submodule: Half Adder (HA)
module HA(
    input a, b,
    output Sum, Cout
);
assign Sum = a ^ b;
assign Cout = a & b;
endmodule

// Submodule: Carry Save Adder (CSA)
module csa(
    input A, B, Cin,
    output Y, Cout
);
assign Y = A ^ B ^ Cin;
assign Cout = (A & B) | (A & Cin) | (B & Cin);
endmodule