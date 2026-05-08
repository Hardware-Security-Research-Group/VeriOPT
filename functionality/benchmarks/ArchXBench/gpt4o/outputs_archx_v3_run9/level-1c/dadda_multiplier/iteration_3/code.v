module dadda_mult(
    input [7:0] A,        // First 8-bit operand
    input [7:0] B,        // Second 8-bit operand
    output [15:0] Y       // 16-bit product result
);

    // Partial Product Generation
    wire [63:0] pp;      // 8x8 Partial Product Matrix
    genvar i, j;
    generate
        for (i = 0; i < 8; i = i + 1) begin : gen_pp_row
            for (j = 0; j < 8; j = j + 1) begin : gen_pp_col
                assign pp[i*8 + j] = A[i] & B[j];  // Generate partial products
            end
        end
    endgenerate

    // Intermediate wires for reduction stages
    wire [5:0] s1, c1;   // Stage 1
    wire [13:0] s2, c2;  // Stage 2
    wire [9:0] s3, c3;   // Stage 3
    wire [11:0] s4, c4;  // Stage 4
    wire [13:0] c5;      // Stage 5

    // Stage 1: Reduce from 8 to 6 Rows
    HA ha1_0(.a(pp[0]), .b(pp[8]), .Sum(s1[0]), .Cout(c1[0]));
    HA ha1_1(.a(pp[16]), .b(pp[24]), .Sum(s1[1]), .Cout(c1[1]));
    HA ha1_2(.a(pp[32]), .b(pp[40]), .Sum(s1[2]), .Cout(c1[2]));
    FA fa1_0(.A(pp[48]), .B(pp[56]), .Cin(pp[1]), .Y(s1[3]), .Cout(c1[3]));
    FA fa1_1(.A(pp[9]), .B(pp[17]), .Cin(pp[25]), .Y(s1[4]), .Cout(c1[4]));
    FA fa1_2(.A(pp[33]), .B(pp[41]), .Cin(pp[49]), .Y(s1[5]), .Cout(c1[5]));

    // Stage 2: Reduce from 6 to 4 Rows
    HA ha2_0(.a(s1[0]), .b(c1[0]), .Sum(s2[0]), .Cout(c2[0]));
    HA ha2_1(.a(s1[1]), .b(c1[1]), .Sum(s2[1]), .Cout(c2[1]));
    FA fa2_0(.A(s1[2]), .B(c1[2]), .Cin(pp[2]), .Y(s2[2]), .Cout(c2[2]));
    FA fa2_1(.A(s1[3]), .B(c1[3]), .Cin(pp[10]), .Y(s2[3]), .Cout(c2[3]));
    FA fa2_2(.A(s1[4]), .B(c1[4]), .Cin(pp[18]), .Y(s2[4]), .Cout(c2[4]));
    FA fa2_3(.A(s1[5]), .B(c1[5]), .Cin(pp[26]), .Y(s2[5]), .Cout(c2[5]));
    FA fa2_4(.A(pp[34]), .B(pp[42]), .Cin(pp[50]), .Y(s2[6]), .Cout(c2[6]));
    FA fa2_5(.A(pp[3]), .B(pp[11]), .Cin(pp[19]), .Y(s2[7]), .Cout(c2[7]));
    FA fa2_6(.A(pp[27]), .B(pp[35]), .Cin(pp[43]), .Y(s2[8]), .Cout(c2[8]));
    FA fa2_7(.A(pp[51]), .B(pp[4]), .Cin(pp[20]), .Y(s2[9]), .Cout(c2[9]));
    FA fa2_8(.A(pp[28]), .B(pp[36]), .Cin(pp[44]), .Y(s2[10]), .Cout(c2[10]));
    FA fa2_9(.A(pp[52]), .B(pp[5]), .Cin(pp[21]), .Y(s2[11]), .Cout(c2[11]));
    FA fa2_10(.A(pp[29]), .B(pp[37]), .Cin(pp[45]), .Y(s2[12]), .Cout(c2[12]));
    FA fa2_11(.A(pp[53]), .B(pp[6]), .Cin(pp[22]), .Y(s2[13]), .Cout(c2[13]));

    // Stage 3: Reduce from 4 to 3 Rows
    HA ha3_0(.a(s2[0]), .b(c2[0]), .Sum(s3[0]), .Cout(c3[0]));
    FA fa3_0(.A(s2[1]), .B(c2[1]), .Cin(s2[2]), .Y(s3[1]), .Cout(c3[1]));
    FA fa3_1(.A(c2[2]), .B(s2[3]), .Cin(c2[3]), .Y(s3[2]), .Cout(c3[2]));
    FA fa3_2(.A(s2[4]), .B(c2[4]), .Cin(s2[5]), .Y(s3[3]), .Cout(c3[3]));
    FA fa3_3(.A(c2[5]), .B(s2[6]), .Cin(c2[6]), .Y(s3[4]), .Cout(c3[4]));
    FA fa3_4(.A(s2[7]), .B(c2[7]), .Cin(s2[8]), .Y(s3[5]), .Cout(c3[5]));
    FA fa3_5(.A(c2[8]), .B(s2[9]), .Cin(c2[9]), .Y(s3[6]), .Cout(c3[6]));
    FA fa3_6(.A(s2[10]), .B(c2[10]), .Cin(s2[11]), .Y(s3[7]), .Cout(c3[7]));
    FA fa3_7(.A(c2[11]), .B(s2[12]), .Cin(c2[12]), .Y(s3[8]), .Cout(c3[8]));
    FA fa3_8(.A(s2[13]), .B(c2[13]), .Cin(pp[7]), .Y(s3[9]), .Cout(c3[9]));

    // Stage 4: Reduce from 3 to 2 Rows
    HA ha4_0(.a(s3[0]), .b(c3[0]), .Sum(s4[0]), .Cout(c4[0]));
    FA fa4_0(.A(s3[1]), .B(c3[1]), .Cin(s3[2]), .Y(s4[1]), .Cout(c4[1]));
    FA fa4_1(.A(c3[2]), .B(s3[3]), .Cin(c3[3]), .Y(s4[2]), .Cout(c4[2]));
    FA fa4_2(.A(s3[4]), .B(c3[4]), .Cin(s3[5]), .Y(s4[3]), .Cout(c4[3]));
    FA fa4_3(.A(c3[5]), .B(s3[6]), .Cin(c3[6]), .Y(s4[4]), .Cout(c4[4]));
    FA fa4_4(.A(s3[7]), .B(c3[7]), .Cin(s3[8]), .Y(s4[5]), .Cout(c4[5]));
    FA fa4_5(.A(c3[8]), .B(s3[9]), .Cin(pp[46]), .Y(s4[6]), .Cout(c4[6]));
    FA fa4_6(.A(pp[54]), .B(pp[62]), .Cin(pp[14]), .Y(s4[7]), .Cout(c4[7]));
    FA fa4_7(.A(pp[23]), .B(pp[30]), .Cin(pp[38]), .Y(s4[8]), .Cout(c4[8]));
    FA fa4_8(.A(pp[47]), .B(pp[55]), .Cin(pp[63]), .Y(s4[9]), .Cout(c4[9]));
    FA fa4_9(.A(pp[15]), .B(pp[31]), .Cin(pp[39]), .Y(s4[10]), .Cout(c4[10]));
    FA fa4_10(.A(pp[48]), .B(pp[56]), .Cin(c4[0]), .Y(s4[11]), .Cout(c4[11]));

    // Stage 5: Final Reduction from 2 to 1 Row
    HA ha5_0(.a(s4[0]), .b(c4[1]), .Sum(Y[1]), .Cout(c5[0]));
    FA fa5_0(.A(s4[1]), .B(c4[2]), .Cin(s4[2]), .Y(Y[2]), .Cout(c5[1]));
    FA fa5_1(.A(c4[3]), .B(s4[3]), .Cin(c4[4]), .Y(Y[3]), .Cout(c5[2]));
    FA fa5_2(.A(s4[4]), .B(c4[5]), .Cin(s4[5]), .Y(Y[4]), .Cout(c5[3]));
    FA fa5_3(.A(c4[6]), .B(s4[6]), .Cin(c4[7]), .Y(Y[5]), .Cout(c5[4]));
    FA fa5_4(.A(s4[7]), .B(c4[8]), .Cin(s4[8]), .Y(Y[6]), .Cout(c5[5]));
    FA fa5_5(.A(c4[9]), .B(s4[9]), .Cin(c4[10]), .Y(Y[7]), .Cout(c5[6]));
    FA fa5_6(.A(s4[10]), .B(c4[11]), .Cin(pp[57]), .Y(Y[8]), .Cout(c5[7]));
    FA fa5_7(.A(pp[24]), .B(pp[32]), .Cin(pp[40]), .Y(Y[9]), .Cout(c5[8]));
    FA fa5_8(.A(pp[49]), .B(pp[58]), .Cin(pp[25]), .Y(Y[10]), .Cout(c5[9]));
    FA fa5_9(.A(pp[33]), .B(pp[41]), .Cin(pp[50]), .Y(Y[11]), .Cout(c5[10]));
    FA fa5_10(.A(pp[59]), .B(pp[26]), .Cin(pp[34]), .Y(Y[12]), .Cout(c5[11]));
    FA fa5_11(.A(pp[42]), .B(pp[51]), .Cin(pp[60]), .Y(Y[13]), .Cout(c5[12]));
    FA fa5_12(.A(pp[27]), .B(pp[35]), .Cin(pp[43]), .Y(Y[14]), .Cout(c5[13]));

    // Final Output Formation
    assign Y[0] = pp[0];  // Directly assign LSB
    assign Y[15] = c5[13]; // Assign MSB from final carry

endmodule

// Half Adder Module
module HA(
    input a, b,
    output Sum, Cout
);
    assign Sum = a ^ b;       // Half Adder Sum
    assign Cout = a & b;      // Half Adder Carry
endmodule

// Carry Save Adder (Full Adder) Module
module FA(
    input A, B, Cin,
    output Y, Cout
);
    assign Y = A ^ B ^ Cin;   // Full Adder Sum
    assign Cout = (A & B) | (B & Cin) | (A & Cin); // Full Adder Carry
endmodule