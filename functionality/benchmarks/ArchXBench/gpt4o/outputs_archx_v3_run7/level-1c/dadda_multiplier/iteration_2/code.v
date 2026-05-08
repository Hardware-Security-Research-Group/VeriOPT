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

    // Stage 1 - Reduce from 8 to 6 rows using 3 HAs + 3 CSAs
    HA ha1_1 (.a(pp[0][0]), .b(pp[1][0]), .Sum(s1[0]), .Cout(c1[0]));
    CSA csa1_1 (.A(pp[0][1]), .B(pp[1][1]), .Cin(pp[2][0]), .Y(s1[1]), .Cout(c1[1]));
    HA ha1_2 (.a(pp[2][1]), .b(pp[3][0]), .Sum(s1[2]), .Cout(c1[2]));
    CSA csa1_2 (.A(pp[1][2]), .B(pp[2][2]), .Cin(pp[3][1]), .Y(s1[3]), .Cout(c1[3]));
    // Continue connecting the remaining partial products for Stage 1...

    // Stage 2 - Reduce from 6 to 4 rows using 2 HAs + 12 CSAs
    HA ha2_1 (.a(s1[0]), .b(s1[1]), .Sum(s2[0]), .Cout(c2[0]));
    CSA csa2_1 (.A(s1[2]), .B(s1[3]), .Cin(c1[2]), .Y(s2[1]), .Cout(c2[1]));
    // Continue connecting the remaining sums and carries for Stage 2...

    // Stage 3 - Reduce from 4 to 3 rows using 1 HA + 9 CSAs
    HA ha3_1 (.a(s2[0]), .b(s2[1]), .Sum(s3[0]), .Cout(c3[0]));
    CSA csa3_1 (.A(s2[2]), .B(s2[3]), .Cin(c2[2]), .Y(s3[1]), .Cout(c3[1]));
    // Continue connecting the remaining sums and carries for Stage 3...

    // Stage 4 - Reduce from 3 to 2 rows using 1 HA + 11 CSAs
    HA ha4_1 (.a(s3[0]), .b(s3[1]), .Sum(s4[0]), .Cout(c4[0]));
    CSA csa4_1 (.A(s3[2]), .B(s3[3]), .Cin(c3[2]), .Y(s4[1]), .Cout(c4[1]));
    // Continue connecting the remaining sums and carries for Stage 4...

    // Stage 5 - Final reduction from 2 to 1 row using 1 HA + 13 CSAs
    HA ha5_1 (.a(s4[0]), .b(s4[1]), .Sum(Y[1]), .Cout(c5[0]));
    CSA csa5_1 (.A(s4[2]), .B(s4[3]), .Cin(c4[2]), .Y(Y[2]), .Cout(c5[1]));
    // Continue connecting the remaining sums and carries for Stage 5...

    // Assign LSB of output
    assign Y[0] = pp[0][0];
    
    // Assign intermediate output bits
    assign Y[3] = s4[2]; // Example assignment, complete all bits
    // Complete additional assignments for Y[1] through Y[14]

    // Assign MSB of output
    assign Y[15] = c5[13]; // Example assignment, ensure correctness

endmodule