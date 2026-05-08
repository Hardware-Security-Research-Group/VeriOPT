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
    wire [7:0] pp [7:0];  // Partial product matrix
    wire [5:0] s1, c1;    // Stage 1
    wire [11:0] s2, c2;   // Stage 2
    wire [8:0] s3, c3;    // Stage 3
    wire [6:0] s4, c4;    // Stage 4
    wire [5:0] s5, c5;    // Stage 5

    // Generate partial products
    genvar i, j;
    generate
        for (i = 0; i < 8; i = i + 1) begin: partial_products
            for (j = 0; j < 8; j = j + 1) begin: bit_and
                assign pp[i][j] = A[i] & B[j];
            end
        end
    endgenerate

    // Stage 1: Reduce from 8 to 6 rows
    CSA csa1_0 (.A(pp[0][0]), .B(pp[1][0]), .Cin(pp[2][0]), .Y(s1[0]), .Cout(c1[0]));
    CSA csa1_1 (.A(pp[3][0]), .B(pp[4][0]), .Cin(pp[5][0]), .Y(s1[1]), .Cout(c1[1]));
    CSA csa1_2 (.A(pp[6][0]), .B(pp[7][0]), .Cin(pp[0][1]), .Y(s1[2]), .Cout(c1[2]));
    CSA csa1_3 (.A(pp[1][1]), .B(pp[2][1]), .Cin(pp[3][1]), .Y(s1[3]), .Cout(c1[3]));
    CSA csa1_4 (.A(pp[4][1]), .B(pp[5][1]), .Cin(pp[6][1]), .Y(s1[4]), .Cout(c1[4]));
    CSA csa1_5 (.A(pp[7][1]), .B(pp[0][2]), .Cin(pp[1][2]), .Y(s1[5]), .Cout(c1[5]));

    // Stage 2: Reduce from 6 to 4 rows
    CSA csa2_0 (.A(s1[0]), .B(c1[0]), .Cin(s1[1]), .Y(s2[0]), .Cout(c2[0]));
    CSA csa2_1 (.A(c1[1]), .B(s1[2]), .Cin(c1[2]), .Y(s2[1]), .Cout(c2[1]));
    CSA csa2_2 (.A(s1[3]), .B(c1[3]), .Cin(s1[4]), .Y(s2[2]), .Cout(c2[2]));
    CSA csa2_3 (.A(c1[4]), .B(s1[5]), .Cin(c1[5]), .Y(s2[3]), .Cout(c2[3]));
    CSA csa2_4 (.A(pp[2][2]), .B(pp[3][2]), .Cin(pp[4][2]), .Y(s2[4]), .Cout(c2[4]));
    CSA csa2_5 (.A(pp[5][2]), .B(pp[6][2]), .Cin(pp[7][2]), .Y(s2[5]), .Cout(c2[5]));

    // Stage 3: Reduce from 4 to 3 rows
    CSA csa3_0 (.A(s2[0]), .B(c2[0]), .Cin(s2[1]), .Y(s3[0]), .Cout(c3[0]));
    CSA csa3_1 (.A(c2[1]), .B(s2[2]), .Cin(c2[2]), .Y(s3[1]), .Cout(c3[1]));
    CSA csa3_2 (.A(s2[3]), .B(c2[3]), .Cin(s2[4]), .Y(s3[2]), .Cout(c3[2]));
    CSA csa3_3 (.A(c2[4]), .B(s2[5]), .Cin(c2[5]), .Y(s3[3]), .Cout(c3[3]));
    CSA csa3_4 (.A(pp[0][3]), .B(pp[1][3]), .Cin(pp[2][3]), .Y(s3[4]), .Cout(c3[4]));

    // Stage 4: Reduce from 3 to 2 rows
    CSA csa4_0 (.A(s3[0]), .B(c3[0]), .Cin(s3[1]), .Y(s4[0]), .Cout(c4[0]));
    CSA csa4_1 (.A(c3[1]), .B(s3[2]), .Cin(c3[2]), .Y(s4[1]), .Cout(c4[1]));
    CSA csa4_2 (.A(s3[3]), .B(c3[3]), .Cin(s3[4]), .Y(s4[2]), .Cout(c4[2]));
    CSA csa4_3 (.A(pp[3][3]), .B(pp[4][3]), .Cin(pp[5][3]), .Y(s4[3]), .Cout(c4[3]));

    // Stage 5: Final reduction from 2 to 1 row
    CSA csa5_0 (.A(s4[0]), .B(c4[0]), .Cin(s4[1]), .Y(s5[0]), .Cout(c5[0]));
    CSA csa5_1 (.A(c4[1]), .B(s4[2]), .Cin(c4[2]), .Y(s5[1]), .Cout(c5[1]));
    CSA csa5_2 (.A(s4[3]), .B(c4[3]), .Cin(pp[6][3]), .Y(s5[2]), .Cout(c5[2]));

    // Assign LSB of output
    assign Y[0] = pp[0][0];

    // Assign remaining bits appropriately, ensuring all stages are connected
    assign Y[1] = s5[0];
    assign Y[2] = s5[1];
    assign Y[3] = s5[2];
    assign Y[4] = c5[0];
    assign Y[5] = c5[1];
    assign Y[6] = c5[2];
    assign Y[7] = s4[2];
    assign Y[8] = s4[3];
    assign Y[9] = c4[3];
    assign Y[10] = pp[7][3];
    assign Y[11] = pp[7][4];
    assign Y[12] = pp[7][5];
    assign Y[13] = pp[7][6];
    assign Y[14] = pp[7][7];
    assign Y[15] = 1'b0; // Ensure MSB is assigned to prevent undefined state

endmodule