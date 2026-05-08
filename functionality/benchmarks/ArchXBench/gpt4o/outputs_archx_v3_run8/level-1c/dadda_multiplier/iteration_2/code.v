// Half Adder Module
module HA(
    input a, b,
    output Sum, Cout
);
    assign Sum = a ^ b;   // Sum calculation
    assign Cout = a & b;  // Carry-out calculation
endmodule

// Carry Save Adder Module
module CSA(
    input A, B, Cin,
    output Y, Cout
);
    assign Y = A ^ B ^ Cin;             // Sum calculation
    assign Cout = (A & B) | (B & Cin) | (A & Cin); // Carry-out calculation
endmodule

// Dadda Multiplier Module
module dadda_mult(
    input [7:0] A,
    input [7:0] B,
    output [15:0] Y
);

    // Step 2: Partial Product Generation
    wire [7:0] pp[7:0]; // Partial products
    genvar i, j;
    generate
        for (i = 0; i < 8; i = i + 1) begin : pp_gen
            for (j = 0; j < 8; j = j + 1) begin : pp_inner_gen
                assign pp[i][j] = A[i] & B[j]; // Generate partial products
            end
        end
    endgenerate

    // Step 3: Declare Internal Wires for Reduction Stages
    wire [5:0] s1, c1;    // Stage 1 wires
    wire [13:0] s2, c2;   // Stage 2 wires
    wire [9:0] s3, c3;    // Stage 3 wires
    wire [11:0] s4, c4;   // Stage 4 wires
    wire [13:0] s5, c5;   // Stage 5 wires

    // Step 4: Reduction Stages

    // Stage 1: Reduce from 8 to 6 rows
    // 3 HAs and 3 CSAs
    HA ha1(.a(pp[0][1]), .b(pp[1][0]), .Sum(s1[0]), .Cout(c1[0]));
    HA ha2(.a(pp[0][2]), .b(pp[1][1]), .Sum(s1[1]), .Cout(c1[1]));
    HA ha3(.a(pp[0][3]), .b(pp[1][2]), .Sum(s1[2]), .Cout(c1[2]));
    CSA csa1(.A(pp[0][4]), .B(pp[1][3]), .Cin(pp[2][2]), .Y(s1[3]), .Cout(c1[3]));
    CSA csa2(.A(pp[0][5]), .B(pp[1][4]), .Cin(pp[2][3]), .Y(s1[4]), .Cout(c1[4]));
    CSA csa3(.A(pp[0][6]), .B(pp[1][5]), .Cin(pp[2][4]), .Y(s1[5]), .Cout(c1[5]));

    // Stage 2: Reduce from 6 to 4 rows
    // 2 HAs + 12 CSAs
    HA ha4(.a(pp[0][7]), .b(pp[1][6]), .Sum(s2[0]), .Cout(c2[0]));
    HA ha5(.a(pp[1][7]), .b(pp[2][6]), .Sum(s2[1]), .Cout(c2[1]));
    CSA csa4(.A(pp[2][0]), .B(pp[3][0]), .Cin(c1[0]), .Y(s2[2]), .Cout(c2[2]));
    CSA csa5(.A(pp[2][1]), .B(s1[0]), .Cin(c1[1]), .Y(s2[3]), .Cout(c2[3]));
    CSA csa6(.A(pp[3][1]), .B(s1[1]), .Cin(c1[2]), .Y(s2[4]), .Cout(c2[4]));
    CSA csa7(.A(pp[3][2]), .B(s1[2]), .Cin(c1[3]), .Y(s2[5]), .Cout(c2[5]));
    CSA csa8(.A(pp[3][3]), .B(s1[3]), .Cin(c1[4]), .Y(s2[6]), .Cout(c2[6]));
    CSA csa9(.A(pp[3][4]), .B(s1[4]), .Cin(c1[5]), .Y(s2[7]), .Cout(c2[7]));
    CSA csa10(.A(pp[3][5]), .B(pp[2][5]), .Cin(pp[4][4]), .Y(s2[8]), .Cout(c2[8]));
    CSA csa11(.A(pp[3][6]), .B(pp[4][5]), .Cin(pp[5][4]), .Y(s2[9]), .Cout(c2[9]));
    CSA csa12(.A(pp[3][7]), .B(pp[4][6]), .Cin(pp[5][5]), .Y(s2[10]), .Cout(c2[10]));
    CSA csa13(.A(pp[4][7]), .B(pp[5][6]), .Cin(pp[6][5]), .Y(s2[11]), .Cout(c2[11]));
    CSA csa14(.A(pp[5][7]), .B(pp[6][6]), .Cin(pp[7][5]), .Y(s2[12]), .Cout(c2[12]));

    // Stage 3: Reduce from 4 to 3 rows
    // 1 HA + 9 CSAs
    HA ha6(.a(pp[6][7]), .b(pp[7][6]), .Sum(s3[0]), .Cout(c3[0]));
    CSA csa15(.A(pp[7][7]), .B(s2[0]), .Cin(c2[0]), .Y(s3[1]), .Cout(c3[1]));
    CSA csa16(.A(s2[1]), .B(s2[2]), .Cin(c2[2]), .Y(s3[2]), .Cout(c3[2]));
    CSA csa17(.A(s2[3]), .B(s2[4]), .Cin(c2[4]), .Y(s3[3]), .Cout(c3[3]));
    CSA csa18(.A(s2[5]), .B(s2[6]), .Cin(c2[6]), .Y(s3[4]), .Cout(c3[4]));
    CSA csa19(.A(s2[7]), .B(s2[8]), .Cin(c2[8]), .Y(s3[5]), .Cout(c3[5]));
    CSA csa20(.A(s2[9]), .B(s2[10]), .Cin(c2[10]), .Y(s3[6]), .Cout(c3[6]));
    CSA csa21(.A(s2[11]), .B(s2[12]), .Cin(c2[12]), .Y(s3[7]), .Cout(c3[7]));
    CSA csa22(.A(c2[13]), .B(s2[13]), .Cin(pp[5][5]), .Y(s3[8]), .Cout(c3[8]));

    // Stage 4: Reduce from 3 to 2 rows
    // 1 HA + 11 CSAs
    HA ha7(.a(s3[0]), .b(c3[0]), .Sum(s4[0]), .Cout(c4[0]));
    CSA csa23(.A(s3[1]), .B(c3[1]), .Cin(s3[2]), .Y(s4[1]), .Cout(c4[1]));
    CSA csa24(.A(s3[3]), .B(c3[3]), .Cin(s3[4]), .Y(s4[2]), .Cout(c4[2]));
    CSA csa25(.A(s3[5]), .B(c3[5]), .Cin(s3[6]), .Y(s4[3]), .Cout(c4[3]));
    CSA csa26(.A(s3[7]), .B(c3[7]), .Cin(s3[8]), .Y(s4[4]), .Cout(c4[4]));
    CSA csa27(.A(c3[9]), .B(s3[9]), .Cin(pp[6][6]), .Y(s4[5]), .Cout(c4[5]));
    CSA csa28(.A(pp[7][7]), .B(c3[10]), .Cin(s3[10]), .Y(s4[6]), .Cout(c4[6]));
    CSA csa29(.A(c3[11]), .B(s3[11]), .Cin(pp[7][6]), .Y(s4[7]), .Cout(c4[7]));
    CSA csa30(.A(c3[12]), .B(s3[12]), .Cin(pp[7][5]), .Y(s4[8]), .Cout(c4[8]));
    CSA csa31(.A(c3[13]), .B(s3[13]), .Cin(pp[7][4]), .Y(s4[9]), .Cout(c4[9]));
    CSA csa32(.A(pp[7][3]), .B(c3[14]), .Cin(pp[7][2]), .Y(s4[10]), .Cout(c4[10]));

    // Stage 5: Final reduction from 2 to 1 row
    // 1 HA + 13 CSAs
    HA ha8(.a(s4[0]), .b(c4[0]), .Sum(s5[0]), .Cout(c5[0]));
    CSA csa33(.A(s4[1]), .B(c4[1]), .Cin(s4[2]), .Y(s5[1]), .Cout(c5[1]));
    CSA csa34(.A(s4[3]), .B(c4[3]), .Cin(s4[4]), .Y(s5[2]), .Cout(c5[2]));
    CSA csa35(.A(s4[5]), .B(c4[5]), .Cin(s4[6]), .Y(s5[3]), .Cout(c5[3]));
    CSA csa36(.A(s4[7]), .B(c4[7]), .Cin(s4[8]), .Y(s5[4]), .Cout(c5[4]));
    CSA csa37(.A(s4[9]), .B(c4[9]), .Cin(s4[10]), .Y(s5[5]), .Cout(c5[5]));
    CSA csa38(.A(c4[11]), .B(pp[7][1]), .Cin(pp[7][0]), .Y(s5[6]), .Cout(c5[6]));
    CSA csa39(.A(c5[0]), .B(c5[1]), .Cin(c5[2]), .Y(Y[7]), .Cout(c5[7]));
    CSA csa40(.A(c5[3]), .B(c5[4]), .Cin(c5[5]), .Y(Y[8]), .Cout(c5[8]));
    CSA csa41(.A(c5[6]), .B(c5[7]), .Cin(c5[8]), .Y(Y[9]), .Cout(c5[9]));
    CSA csa42(.A(c5[9]), .B(c5[10]), .Cin(c5[11]), .Y(Y[10]), .Cout(c5[10]));
    CSA csa43(.A(c5[11]), .B(c5[12]), .Cin(c5[13]), .Y(Y[11]), .Cout(c5[11]));
    CSA csa44(.A(c5[14]), .B(c5[15]), .Cin(c5[16]), .Y(Y[12]), .Cout(c5[12]));
    CSA csa45(.A(c5[17]), .B(c5[18]), .Cin(c5[19]), .Y(Y[13]), .Cout(Y[14]));
    assign Y[15] = c5[20]; // Final carry

    // Fixes: Ensure all bits of Y are driven
    assign Y[0] = pp[0][0]; // LSB directly from partial product
    assign Y[1] = s5[0];    // Assign from final stage
    assign Y[2] = s5[1];    // Assign from final stage
    assign Y[3] = s5[2];    // Assign from final stage
    assign Y[4] = s5[3];    // Assign from final stage
    assign Y[5] = s5[4];    // Assign from final stage
    assign Y[6] = s5[5];    // Assign from final stage

endmodule