// Half Adder Module
module HA (
    input a, b,
    output Sum, Cout
);
    assign Sum = a ^ b;    // Sum is XOR of a and b
    assign Cout = a & b;   // Carry out is AND of a and b
endmodule

// Carry Save Adder Module
module CSA (
    input A, B, Cin,
    output Y, Cout
);
    assign Y = A ^ B ^ Cin;          // Sum is XOR of A, B, and Cin
    assign Cout = (A & B) | (A & Cin) | (B & Cin); // Carry out is majority logic
endmodule

// Dadda Multiplier Module
module dadda_mult(
    input [7:0] A,         // First 8-bit operand
    input [7:0] B,         // Second 8-bit operand
    output [15:0] Y        // 16-bit product result
);

    // Step 2: Partial Product Generation
    wire [7:0] pp[7:0];    // Partial products
    genvar i, j;
    generate
        for (i = 0; i < 8; i = i + 1) begin : gen_pp
            for (j = 0; j < 8; j = j + 1) begin : gen_pp_inner
                assign pp[i][j] = A[i] & B[j];  // Generate partial products
            end
        end
    endgenerate

    // Stage 1 Reduction (8 to 6 rows)
    wire [8:0] s1, c1;     // Sum and carry wires for stage 1
    HA ha1_0 (.a(pp[0][1]), .b(pp[1][0]), .Sum(s1[0]), .Cout(c1[0]));
    CSA fa1_1 (.A(pp[0][2]), .B(pp[1][1]), .Cin(pp[2][0]), .Y(s1[1]), .Cout(c1[1]));
    CSA fa1_2 (.A(pp[0][3]), .B(pp[1][2]), .Cin(pp[2][1]), .Y(s1[2]), .Cout(c1[2]));
    CSA fa1_3 (.A(pp[0][4]), .B(pp[1][3]), .Cin(pp[2][2]), .Y(s1[3]), .Cout(c1[3]));
    CSA fa1_4 (.A(pp[0][5]), .B(pp[1][4]), .Cin(pp[2][3]), .Y(s1[4]), .Cout(c1[4]));
    CSA fa1_5 (.A(pp[0][6]), .B(pp[1][5]), .Cin(pp[2][4]), .Y(s1[5]), .Cout(c1[5]));
    CSA fa1_6 (.A(pp[0][7]), .B(pp[1][6]), .Cin(pp[2][5]), .Y(s1[6]), .Cout(c1[6]));
    HA ha1_7 (.a(pp[1][7]), .b(pp[2][6]), .Sum(s1[7]), .Cout(c1[7]));
    assign s1[8] = pp[2][7];  // Directly assign the last bit

    // Stage 2 Reduction (6 to 4 rows)
    wire [11:0] s2, c2;    // Sum and carry wires for stage 2
    HA ha2_0 (.a(s1[0]), .b(pp[3][0]), .Sum(s2[0]), .Cout(c2[0]));
    CSA fa2_1 (.A(s1[1]), .B(pp[3][1]), .Cin(pp[4][0]), .Y(s2[1]), .Cout(c2[1]));
    CSA fa2_2 (.A(s1[2]), .B(pp[3][2]), .Cin(pp[4][1]), .Y(s2[2]), .Cout(c2[2]));
    CSA fa2_3 (.A(s1[3]), .B(pp[3][3]), .Cin(pp[4][2]), .Y(s2[3]), .Cout(c2[3]));
    CSA fa2_4 (.A(s1[4]), .B(pp[3][4]), .Cin(pp[4][3]), .Y(s2[4]), .Cout(c2[4]));
    CSA fa2_5 (.A(s1[5]), .B(pp[3][5]), .Cin(pp[4][4]), .Y(s2[5]), .Cout(c2[5]));
    CSA fa2_6 (.A(s1[6]), .B(pp[3][6]), .Cin(pp[4][5]), .Y(s2[6]), .Cout(c2[6]));
    CSA fa2_7 (.A(s1[7]), .B(pp[3][7]), .Cin(pp[4][6]), .Y(s2[7]), .Cout(c2[7]));
    CSA fa2_8 (.A(s1[8]), .B(pp[4][7]), .Cin(c1[7]), .Y(s2[8]), .Cout(c2[8]));
    HA ha2_9 (.a(pp[5][0]), .b(pp[5][1]), .Sum(s2[9]), .Cout(c2[9]));
    HA ha2_10 (.a(pp[5][2]), .b(pp[5][3]), .Sum(s2[10]), .Cout(c2[10]));
    assign s2[11] = pp[5][4];  // Directly assign leftover bit

    // Stage 3 Reduction (4 to 3 rows)
    wire [11:0] s3, c3;    // Sum and carry wires for stage 3
    HA ha3_0 (.a(s2[0]), .b(c2[0]), .Sum(s3[0]), .Cout(c3[0]));
    CSA fa3_1 (.A(s2[1]), .B(c2[1]), .Cin(s2[9]), .Y(s3[1]), .Cout(c3[1]));
    CSA fa3_2 (.A(s2[2]), .B(c2[2]), .Cin(s2[10]), .Y(s3[2]), .Cout(c3[2]));
    CSA fa3_3 (.A(s2[3]), .B(c2[3]), .Cin(c2[9]), .Y(s3[3]), .Cout(c3[3]));
    CSA fa3_4 (.A(s2[4]), .B(c2[4]), .Cin(c2[10]), .Y(s3[4]), .Cout(c3[4]));
    CSA fa3_5 (.A(s2[5]), .B(c2[5]), .Cin(c3[0]), .Y(s3[5]), .Cout(c3[5]));
    CSA fa3_6 (.A(s2[6]), .B(c2[6]), .Cin(c3[1]), .Y(s3[6]), .Cout(c3[6]));
    CSA fa3_7 (.A(s2[7]), .B(c2[7]), .Cin(c3[2]), .Y(s3[7]), .Cout(c3[7]));
    CSA fa3_8 (.A(s2[8]), .B(c2[8]), .Cin(c3[3]), .Y(s3[8]), .Cout(c3[8]));
    HA ha3_9 (.a(pp[5][5]), .b(pp[5][6]), .Sum(s3[9]), .Cout(c3[9]));
    assign s3[10] = pp[5][7];  // Directly assign leftover bit
    assign s3[11] = pp[6][0];  // Directly assign leftover bit

    // Stage 4 Reduction (3 to 2 rows)
    wire [13:0] s4, c4;    // Sum and carry wires for stage 4
    HA ha4_0 (.a(s3[0]), .b(c3[0]), .Sum(s4[0]), .Cout(c4[0]));
    CSA fa4_1 (.A(s3[1]), .B(c3[1]), .Cin(s3[9]), .Y(s4[1]), .Cout(c4[1]));
    CSA fa4_2 (.A(s3[2]), .B(c3[2]), .Cin(s3[10]), .Y(s4[2]), .Cout(c4[2]));
    CSA fa4_3 (.A(s3[3]), .B(c3[3]), .Cin(s3[11]), .Y(s4[3]), .Cout(c4[3]));
    CSA fa4_4 (.A(s3[4]), .B(c3[4]), .Cin(c3[9]), .Y(s4[4]), .Cout(c4[4]));
    CSA fa4_5 (.A(s3[5]), .B(c3[5]), .Cin(c4[0]), .Y(s4[5]), .Cout(c4[5]));
    CSA fa4_6 (.A(s3[6]), .B(c3[6]), .Cin(c4[1]), .Y(s4[6]), .Cout(c4[6]));
    CSA fa4_7 (.A(s3[7]), .B(c3[7]), .Cin(c4[2]), .Y(s4[7]), .Cout(c4[7]));
    CSA fa4_8 (.A(s3[8]), .B(c3[8]), .Cin(c4[3]), .Y(s4[8]), .Cout(c4[8]));
    HA ha4_9 (.a(pp[6][1]), .b(pp[6][2]), .Sum(s4[9]), .Cout(c4[9]));
    HA ha4_10 (.a(pp[6][3]), .b(pp[6][4]), .Sum(s4[10]), .Cout(c4[10]));
    HA ha4_11 (.a(pp[6][5]), .b(pp[6][6]), .Sum(s4[11]), .Cout(c4[11]));
    assign s4[12] = pp[6][7];  // Directly assign leftover bit
    assign s4[13] = pp[7][0];  // Directly assign leftover bit

    // Stage 5 Final Reduction (2 to 1 row)
    wire [15:0] c5;        // Final carry wires
    HA ha5_0 (.a(s4[0]), .b(c4[0]), .Sum(Y[0]), .Cout(c5[0]));
    CSA fa5_1 (.A(s4[1]), .B(c4[1]), .Cin(c5[0]), .Y(Y[1]), .Cout(c5[1]));
    CSA fa5_2 (.A(s4[2]), .B(c4[2]), .Cin(c5[1]), .Y(Y[2]), .Cout(c5[2]));
    CSA fa5_3 (.A(s4[3]), .B(c4[3]), .Cin(c5[2]), .Y(Y[3]), .Cout(c5[3]));
    CSA fa5_4 (.A(s4[4]), .B(c4[4]), .Cin(c5[3]), .Y(Y[4]), .Cout(c5[4]));
    CSA fa5_5 (.A(s4[5]), .B(c4[5]), .Cin(c5[4]), .Y(Y[5]), .Cout(c5[5]));
    CSA fa5_6 (.A(s4[6]), .B(c4[6]), .Cin(c5[5]), .Y(Y[6]), .Cout(c5[6]));
    CSA fa5_7 (.A(s4[7]), .B(c4[7]), .Cin(c5[6]), .Y(Y[7]), .Cout(c5[7]));
    CSA fa5_8 (.A(s4[8]), .B(c4[8]), .Cin(c5[7]), .Y(Y[8]), .Cout(c5[8]));
    CSA fa5_9 (.A(s4[9]), .B(c4[9]), .Cin(c5[8]), .Y(Y[9]), .Cout(c5[9]));
    CSA fa5_10 (.A(s4[10]), .B(c4[10]), .Cin(c5[9]), .Y(Y[10]), .Cout(c5[10]));
    CSA fa5_11 (.A(s4[11]), .B(c4[11]), .Cin(c5[10]), .Y(Y[11]), .Cout(c5[11]));
    
    // Ensuring the final bits are driven correctly
    assign Y[12] = s4[12];      // Directly assign since no further reduction needed
    assign Y[13] = s4[13];      // Directly assign since no further reduction needed
    assign Y[14] = c5[11];      // Assign final carry as LSB of remaining bits
    assign Y[15] = c4[13];      // Assign final carry as MSB

endmodule