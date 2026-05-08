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
    wire [12:0] s2, c2;   // Stage 2 wires
    wire [9:0] s3, c3;    // Stage 3 wires
    wire [6:0] s4, c4;    // Stage 4 wires

    // Step 4: Reduction Stages

    // Stage 1: Reduce from 8 to 6 rows
    HA ha1(.a(pp[0][1]), .b(pp[1][0]), .Sum(s1[0]), .Cout(c1[0]));
    HA ha2(.a(pp[0][2]), .b(pp[1][1]), .Sum(s1[1]), .Cout(c1[1]));
    HA ha3(.a(pp[0][3]), .b(pp[1][2]), .Sum(s1[2]), .Cout(c1[2]));
    CSA csa1(.A(pp[0][4]), .B(pp[1][3]), .Cin(pp[2][2]), .Y(s1[3]), .Cout(c1[3]));
    CSA csa2(.A(pp[0][5]), .B(pp[1][4]), .Cin(pp[2][3]), .Y(s1[4]), .Cout(c1[4]));
    CSA csa3(.A(pp[0][6]), .B(pp[1][5]), .Cin(pp[2][4]), .Y(s1[5]), .Cout(c1[5]));

    // Stage 2: Reduce from 6 to 4 rows
    HA ha4(.a(pp[0][7]), .b(pp[1][6]), .Sum(s2[0]), .Cout(c2[0]));
    HA ha5(.a(pp[1][7]), .b(pp[2][6]), .Sum(s2[1]), .Cout(c2[1]));
    CSA csa4(.A(c1[0]), .B(s1[0]), .Cin(pp[2][0]), .Y(s2[2]), .Cout(c2[2]));
    CSA csa5(.A(c1[1]), .B(s1[1]), .Cin(pp[2][1]), .Y(s2[3]), .Cout(c2[3]));
    CSA csa6(.A(c1[2]), .B(s1[2]), .Cin(pp[3][1]), .Y(s2[4]), .Cout(c2[4]));
    CSA csa7(.A(c1[3]), .B(s1[3]), .Cin(pp[3][2]), .Y(s2[5]), .Cout(c2[5]));
    CSA csa8(.A(c1[4]), .B(s1[4]), .Cin(pp[3][3]), .Y(s2[6]), .Cout(c2[6]));
    CSA csa9(.A(c1[5]), .B(s1[5]), .Cin(pp[3][4]), .Y(s2[7]), .Cout(c2[7]));
    CSA csa10(.A(pp[2][5]), .B(pp[3][5]), .Cin(pp[4][4]), .Y(s2[8]), .Cout(c2[8]));
    CSA csa11(.A(pp[3][6]), .B(pp[4][5]), .Cin(pp[5][4]), .Y(s2[9]), .Cout(c2[9]));
    CSA csa12(.A(pp[3][7]), .B(pp[4][6]), .Cin(pp[5][5]), .Y(s2[10]), .Cout(c2[10]));
    CSA csa13(.A(pp[4][7]), .B(pp[5][6]), .Cin(pp[6][5]), .Y(s2[11]), .Cout(c2[11]));
    CSA csa14(.A(pp[5][7]), .B(pp[6][6]), .Cin(pp[7][5]), .Y(s2[12]), .Cout(c2[12]));

    // Stage 3: Reduce from 4 to 3 rows
    HA ha6(.a(pp[6][7]), .b(pp[7][6]), .Sum(s3[0]), .Cout(c3[0]));
    CSA csa15(.A(c2[0]), .B(s2[0]), .Cin(pp[7][7]), .Y(s3[1]), .Cout(c3[1]));
    CSA csa16(.A(c2[1]), .B(s2[1]), .Cin(s2[2]), .Y(s3[2]), .Cout(c3[2]));
    CSA csa17(.A(c2[2]), .B(s2[3]), .Cin(s2[4]), .Y(s3[3]), .Cout(c3[3]));
    CSA csa18(.A(c2[3]), .B(s2[5]), .Cin(s2[6]), .Y(s3[4]), .Cout(c3[4]));
    CSA csa19(.A(c2[4]), .B(s2[7]), .Cin(s2[8]), .Y(s3[5]), .Cout(c3[5]));
    CSA csa20(.A(c2[5]), .B(s2[9]), .Cin(s2[10]), .Y(s3[6]), .Cout(c3[6]));
    CSA csa21(.A(c2[6]), .B(s2[11]), .Cin(s2[12]), .Y(s3[7]), .Cout(c3[7]));
    CSA csa22(.A(c2[7]), .B(c2[8]), .Cin(c2[9]), .Y(s3[8]), .Cout(c3[8]));
    CSA csa23(.A(c2[10]), .B(c2[11]), .Cin(c2[12]), .Y(s3[9]), .Cout(c3[9]));

    // Stage 4: Reduce from 3 to 2 rows
    HA ha7(.a(s3[0]), .b(c3[0]), .Sum(s4[0]), .Cout(c4[0]));
    CSA csa24(.A(s3[1]), .B(c3[1]), .Cin(s3[2]), .Y(s4[1]), .Cout(c4[1]));
    CSA csa25(.A(s3[3]), .B(c3[2]), .Cin(s3[4]), .Y(s4[2]), .Cout(c4[2]));
    CSA csa26(.A(s3[5]), .B(c3[3]), .Cin(s3[6]), .Y(s4[3]), .Cout(c4[3]));
    CSA csa27(.A(s3[7]), .B(c3[4]), .Cin(s3[8]), .Y(s4[4]), .Cout(c4[4]));
    CSA csa28(.A(s3[9]), .B(c3[5]), .Cin(c3[6]), .Y(s4[5]), .Cout(c4[5]));
    CSA csa29(.A(c3[7]), .B(c3[8]), .Cin(c3[9]), .Y(s4[6]), .Cout(c4[6]));

    // Final Stage: Compute Y
    assign Y[0] = pp[0][0]; // LSB
    assign Y[1] = s4[0];
    assign Y[2] = s4[1];
    assign Y[3] = s4[2];
    assign Y[4] = s4[3];
    assign Y[5] = s4[4];
    assign Y[6] = s4[5];
    assign Y[7] = s4[6];
    assign Y[8] = c4[0];
    assign Y[9] = c4[1];
    assign Y[10] = c4[2];
    assign Y[11] = c4[3];
    assign Y[12] = c4[4];
    assign Y[13] = c4[5];
    assign Y[14] = c4[6];
    assign Y[15] = 0; // Since this is a multiplication, the MSB will be 0 if the inputs are within range.

endmodule