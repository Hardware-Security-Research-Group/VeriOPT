module dadda_mult(
    input [7:0] A,
    input [7:0] B,
    output [15:0] Y
);

// Step 1: Partial Product Generation
wire [7:0] pp[7:0]; // Partial product array
genvar i, j;
generate
    for (i = 0; i < 8; i = i + 1) begin : pp_gen
        for (j = 0; j < 8; j = j + 1) begin
            assign pp[i][j] = A[i] & B[j];
        end
    end
endgenerate

// Step 2: Stage 1 Reduction (8 -> 6 Rows)
wire [5:0] s1, c1; // Wires for Stage 1 reduction outputs
// Implement Half Adders and Carry Save Adders for Stage 1
HA ha1_0 (.a(pp[0][1]), .b(pp[1][0]), .Sum(s1[0]), .Cout(c1[0]));
CSA csa1_0 (.A(pp[0][2]), .B(pp[1][1]), .Cin(pp[2][0]), .Y(s1[1]), .Cout(c1[1]));
// Add more HAs and CSAs for complete reduction
HA ha1_1 (.a(pp[3][0]), .b(pp[2][1]), .Sum(s1[2]), .Cout(c1[2]));
CSA csa1_1 (.A(pp[0][3]), .B(pp[1][2]), .Cin(pp[2][1]), .Y(s1[3]), .Cout(c1[3]));
CSA csa1_2 (.A(pp[3][1]), .B(pp[4][0]), .Cin(pp[2][2]), .Y(s1[4]), .Cout(c1[4]));
HA ha1_2 (.a(pp[3][2]), .b(pp[4][1]), .Sum(s1[5]), .Cout(c1[5]));

// Step 3: Stage 2 Reduction (6 -> 4 Rows)
wire [13:0] s2, c2; // Wires for Stage 2 reduction outputs
// Implement Half Adders and Carry Save Adders for Stage 2
HA ha2_0 (.a(s1[0]), .b(c1[0]), .Sum(s2[0]), .Cout(c2[0]));
CSA csa2_0 (.A(s1[1]), .B(c1[1]), .Cin(c1[2]), .Y(s2[1]), .Cout(c2[1]));
CSA csa2_1 (.A(s1[2]), .B(c1[3]), .Cin(c1[4]), .Y(s2[2]), .Cout(c2[2]));
CSA csa2_2 (.A(s1[3]), .B(c1[5]), .Cin(pp[5][0]), .Y(s2[3]), .Cout(c2[3]));
// Additional logic to handle remaining columns

// Step 4: Stage 3 Reduction (4 -> 3 Rows)
wire [9:0] s3, c3; // Wires for Stage 3 reduction outputs
// Implement Half Adders and Carry Save Adders for Stage 3
HA ha3_0 (.a(s2[0]), .b(c2[0]), .Sum(s3[0]), .Cout(c3[0]));
CSA csa3_0 (.A(s2[1]), .B(c2[1]), .Cin(c2[2]), .Y(s3[1]), .Cout(c3[1]));
CSA csa3_1 (.A(s2[2]), .B(c2[3]), .Cin(pp[6][0]), .Y(s3[2]), .Cout(c3[2]));
// Additional logic to handle remaining columns

// Step 5: Stage 4 Reduction (3 -> 2 Rows)
wire [11:0] s4, c4; // Wires for Stage 4 reduction outputs
// Implement Half Adders and Carry Save Adders for Stage 4
HA ha4_0 (.a(s3[0]), .b(c3[0]), .Sum(s4[0]), .Cout(c4[0]));
CSA csa4_0 (.A(s3[1]), .B(c3[1]), .Cin(c3[2]), .Y(s4[1]), .Cout(c4[1]));
CSA csa4_1 (.A(s3[2]), .B(pp[7][0]), .Cin(pp[6][1]), .Y(s4[2]), .Cout(c4[2]));
// Additional logic to handle remaining columns

// Step 6: Stage 5 Reduction (2 -> 1 Row)
wire [13:0] c5; // Wires for final reduction outputs
// Implement Half Adders and Carry Save Adders for Stage 5
HA ha5_0 (.a(s4[0]), .b(c4[0]), .Sum(Y[1]), .Cout(c5[0]));
CSA csa5_0 (.A(s4[1]), .B(c4[1]), .Cin(c4[2]), .Y(Y[2]), .Cout(c5[1]));
// Additional logic to combine all bits

// Step 7: Final Addition
assign Y[0] = pp[0][0]; // Direct assignment for LSB
// Ensure proper final addition of the last two rows of sums and carries
assign Y[15] = c5[13]; // Assign MSB of output
// Implement the full addition logic for Y[1] to Y[14]

endmodule

// Half Adder Module
module HA(
    input a, b,
    output Sum, Cout
);
    assign Sum = a ^ b;
    assign Cout = a & b;
endmodule

// Carry Save Adder Module
module CSA(
    input A, B, Cin,
    output Y, Cout
);
    assign Y = A ^ B ^ Cin;
    assign Cout = (A & B) | (B & Cin) | (Cin & A);
endmodule