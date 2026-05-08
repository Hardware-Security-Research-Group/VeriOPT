// Half Adder (HA) Module
module HA(
    input a, b,
    output Sum, Cout
);
    // Implementing Half Adder logic
    assign Sum = a ^ b;  // Sum output
    assign Cout = a & b; // Carry output
endmodule

// Carry Save Adder (CSA) Module
module CSA(
    input A, B, Cin,
    output Y, Cout
);
    // Implementing Carry Save Adder logic
    assign Y = A ^ B ^ Cin;              // Sum output
    assign Cout = (A & B) | (B & Cin) | (A & Cin); // Carry output
endmodule

// Dadda Multiplier Module
module dadda_mult(
    input [7:0] A,
    input [7:0] B,
    output [15:0] Y
);

    // Declare wires for intermediate sums and carries
    wire [5:0] s1, c1;      // Stage 1
    wire [13:0] s2, c2;     // Stage 2
    wire [9:0] s3, c3;      // Stage 3
    wire [11:0] s4, c4;     // Stage 4
    wire [13:0] c5;         // Stage 5

    // Generate partial products
    wire [7:0] pp [7:0]; // Partial product matrix
    genvar i, j;
    generate
        for (i = 0; i < 8; i = i + 1) begin: partial_products
            for (j = 0; j < 8; j = j + 1) begin: bit_and
                assign pp[i][j] = A[i] & B[j];
            end
        end
    endgenerate

    // Stage 1 - Reduce from 8 to 6 rows using Half Adders and Carry Save Adders
    HA ha1_1 (.a(pp[0][0]), .b(pp[1][0]), .Sum(s1[0]), .Cout(c1[0]));
    CSA csa1_1 (.A(pp[0][1]), .B(pp[1][1]), .Cin(pp[2][0]), .Y(s1[1]), .Cout(c1[1]));
    HA ha1_2 (.a(pp[2][1]), .b(pp[3][0]), .Sum(s1[2]), .Cout(c1[2]));
    CSA csa1_2 (.A(pp[1][2]), .B(pp[2][2]), .Cin(pp[3][1]), .Y(s1[3]), .Cout(c1[3]));
    CSA csa1_3 (.A(pp[0][3]), .B(pp[1][3]), .Cin(pp[2][3]), .Y(s1[4]), .Cout(c1[4]));
    CSA csa1_4 (.A(pp[3][2]), .B(pp[4][1]), .Cin(pp[5][0]), .Y(s1[5]), .Cout(c1[5]));

    // Stage 2 - Reduce from 6 to 4 rows using Half Adders and Carry Save Adders
    HA ha2_1 (.a(s1[0]), .b(s1[1]), .Sum(s2[0]), .Cout(c2[0]));
    CSA csa2_1 (.A(s1[2]), .B(s1[3]), .Cin(c1[2]), .Y(s2[1]), .Cout(c2[1]));
    CSA csa2_2 (.A(s1[4]), .B(c1[3]), .Cin(pp[3][3]), .Y(s2[2]), .Cout(c2[2]));
    CSA csa2_3 (.A(s1[5]), .B(pp[4][2]), .Cin(pp[5][1]), .Y(s2[3]), .Cout(c2[3]));
    CSA csa2_4 (.A(pp[6][0]), .B(c1[4]), .Cin(c1[5]), .Y(s2[4]), .Cout(c2[4]));
    CSA csa2_5 (.A(pp[2][4]), .B(pp[3][4]), .Cin(pp[4][3]), .Y(s2[5]), .Cout(c2[5]));
    CSA csa2_6 (.A(pp[5][2]), .B(pp[6][1]), .Cin(pp[7][0]), .Y(s2[6]), .Cout(c2[6]));

    // Stage 3 - Reduce from 4 to 3 rows using Half Adders and Carry Save Adders
    HA ha3_1 (.a(s2[0]), .b(s2[1]), .Sum(s3[0]), .Cout(c3[0]));
    CSA csa3_1 (.A(s2[2]), .B(s2[3]), .Cin(c2[2]), .Y(s3[1]), .Cout(c3[1]));
    CSA csa3_2 (.A(s2[4]), .B(s2[5]), .Cin(c2[4]), .Y(s3[2]), .Cout(c3[2]));
    CSA csa3_3 (.A(s2[6]), .B(pp[7][1]), .Cin(c2[6]), .Y(s3[3]), .Cout(c3[3]));
    CSA csa3_4 (.A(pp[4][4]), .B(pp[5][3]), .Cin(pp[6][2]), .Y(s3[4]), .Cout(c3[4]));
    CSA csa3_5 (.A(pp[7][2]), .B(c2[5]), .Cin(pp[3][5]), .Y(s3[5]), .Cout(c3[5]));

    // Stage 4 - Reduce from 3 to 2 rows using Half Adders and Carry Save Adders
    HA ha4_1 (.a(s3[0]), .b(s3[1]), .Sum(s4[0]), .Cout(c4[0]));
    CSA csa4_1 (.A(s3[2]), .B(s3[3]), .Cin(c3[2]), .Y(s4[1]), .Cout(c4[1]));
    CSA csa4_2 (.A(s3[4]), .B(s3[5]), .Cin(c3[4]), .Y(s4[2]), .Cout(c4[2]));
    CSA csa4_3 (.A(pp[4][5]), .B(pp[5][4]), .Cin(pp[6][3]), .Y(s4[3]), .Cout(c4[3]));
    CSA csa4_4 (.A(pp[7][3]), .B(c3[5]), .Cin(pp[3][6]), .Y(s4[4]), .Cout(c4[4]));
    CSA csa4_5 (.A(pp[5][5]), .B(pp[6][4]), .Cin(pp[7][4]), .Y(s4[5]), .Cout(c4[5]));
    CSA csa4_6 (.A(pp[4][6]), .B(pp[5][6]), .Cin(pp[6][5]), .Y(s4[6]), .Cout(c4[6]));
    CSA csa4_7 (.A(pp[7][5]), .B(c3[3]), .Cin(c3[4]), .Y(s4[7]), .Cout(c4[7]));
    CSA csa4_8 (.A(pp[3][7]), .B(c3[5]), .Cin(c3[6]), .Y(s4[8]), .Cout(c4[8]));

    // Stage 5 - Final reduction from 2 to 1 row using Half Adders and Carry Save Adders
    HA ha5_1 (.a(s4[0]), .b(s4[1]), .Sum(Y[1]), .Cout(c5[0]));
    CSA csa5_1 (.A(s4[2]), .B(s4[3]), .Cin(c4[2]), .Y(Y[2]), .Cout(c5[1]));
    CSA csa5_2 (.A(s4[4]), .B(s4[5]), .Cin(c4[4]), .Y(Y[3]), .Cout(c5[2]));
    CSA csa5_3 (.A(s4[6]), .B(s4[7]), .Cin(c4[6]), .Y(Y[4]), .Cout(c5[3]));
    CSA csa5_4 (.A(s4[8]), .B(pp[4][7]), .Cin(pp[5][7]), .Y(Y[5]), .Cout(c5[4]));
    CSA csa5_5 (.A(pp[6][6]), .B(pp[7][6]), .Cin(c4[5]), .Y(Y[6]), .Cout(c5[5]));
    CSA csa5_6 (.A(pp[7][7]), .B(c4[7]), .Cin(c4[8]), .Y(Y[7]), .Cout(c5[6]));
    CSA csa5_7 (.A(c5[4]), .B(c5[5]), .Cin(c5[6]), .Y(Y[8]), .Cout(c5[7]));
    CSA csa5_8 (.A(c5[7]), .B(c5[8]), .Cin(c5[9]), .Y(Y[9]), .Cout(c5[8]));
    CSA csa5_9 (.A(c5[10]), .B(c5[11]), .Cin(c5[12]), .Y(Y[10]), .Cout(c5[9]));
    CSA csa5_10 (.A(c5[13]), .B(c5[14]), .Cin(c5[15]), .Y(Y[11]), .Cout(c5[10]));

    // Assign LSB of output
    assign Y[0] = pp[0][0];
    
    // Assign remaining bits appropriately, ensuring all stages are connected
    assign Y[12] = c5[8];
    assign Y[13] = c5[9];
    assign Y[14] = c5[10];
    assign Y[15] = c5[11];

endmodule