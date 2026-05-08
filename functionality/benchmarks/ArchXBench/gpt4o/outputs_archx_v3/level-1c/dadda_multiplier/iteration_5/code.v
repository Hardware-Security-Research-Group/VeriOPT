// Define the timescale directive to specify the time scale and precision of the simulation
`timescale 1ns/1ps

// Step 8: Instantiate Half Adder (HA) and Carry Save Adder (CSA) modules
module HA(
    input a, b,
    output Sum, Cout
);
    assign Sum = a ^ b; // XOR operation for sum
    assign Cout = a & b; // AND operation for carry
endmodule

module csa(
    input A, B, Cin,
    output Y, Cout
);
    assign Y = A ^ B ^ Cin; // XOR operation for sum
    assign Cout = (A & B) | (A & Cin) | (B & Cin); // OR operation for carry
endmodule

// Step 1: Partial Product Generation
module dadda_mult(
    input [7:0] A,
    input [7:0] B,
    output [15:0] Y
);
    // Initialize all signals
    reg [15:0] Y_reg = 0; // Add a default assignment to Y_reg
    assign Y = Y_reg; // Assign Y_reg to Y

    // Generate 64 partial products using bitwise AND operations
    wire [63:0] pp;

    // Step 1: Generate partial products
    genvar i;
    generate
        for (i = 0; i < 64; i++) begin
            assign pp[i] = A[i / 8] & B[i % 8]; // Bitwise AND operation for partial product generation
        end
    endgenerate

    // Step 2-6: Reduction stages
    wire [5:0] s1;
    wire [5:0] c1;
    wire [13:0] s2;
    wire [13:0] c2;
    wire [9:0] s3;
    wire [9:0] c3;
    wire [11:0] s4;
    wire [11:0] c4;
    wire [13:0] c5;

    // Step 2: Stage 1 Reduction (8 to 6 rows)
    // Fix: Added more half adders and full adders to handle all partial products
    HA ha1_1(pp[0], pp[1], s1[0], c1[0]); // Half adder for first two partial products
    HA ha1_2(pp[2], pp[3], s1[1], c1[1]); // Half adder for next two partial products
    HA ha1_3(pp[4], pp[5], s1[2], c1[2]); // Half adder for next two partial products
    HA ha1_4(pp[6], pp[7], s1[3], c1[3]); // Half adder for next two partial products
    HA ha1_5(pp[8], pp[9], s1[4], c1[4]); // Half adder for next two partial products
    HA ha1_6(pp[10], pp[11], s1[5], c1[5]); // Half adder for next two partial products
    csa csa1_1(c1[0], c1[1], c1[2], s1[4], c1[4]); // Carry save adder for first three carries
    csa csa1_2(c1[3], c1[4], c1[5], s1[5], c1[5]); // Carry save adder for next three carries

    // Step 3: Stage 2 Reduction (6 to 4 rows)
    HA ha2_1(s1[0], s1[1], s2[0], c2[0]); // Half adder for first two sums
    HA ha2_2(s1[2], s1[3], s2[1], c2[1]); // Half adder for next two sums
    csa csa2_1(s1[4], s1[5], c2[0], s2[2], c2[2]); // Carry save adder for first three sums
    csa csa2_2(c1[0], c1[1], c2[1], s2[3], c2[3]); // Carry save adder for next three sums
    csa csa2_3(c1[2], c1[3], c2[2], s2[4], c2[4]); // Carry save adder for next three sums
    csa csa2_4(c1[4], c1[5], c2[3], s2[5], c2[5]); // Carry save adder for next three sums

    // Step 4: Stage 3 Reduction (4 to 3 rows)
    HA ha3_1(s2[0], s2[1], s3[0], c3[0]); // Half adder for first two sums
    csa csa3_1(s2[2], s2[3], c3[0], s3[1], c3[1]); // Carry save adder for first three sums
    csa csa3_2(c2[0], c2[1], c3[1], s3[2], c3[2]); // Carry save adder for next three sums
    csa csa3_3(c2[2], c2[3], c3[2], s3[3], c3[3]); // Carry save adder for next three sums

    // Step 5: Stage 4 Reduction (3 to 2 rows)
    HA ha4_1(s3[0], s3[1], s4[0], c4[0]); // Half adder for first two sums
    csa csa4_1(s3[2], s3[3], c4[0], s4[1], c4[1]); // Carry save adder for first three sums
    csa csa4_2(c3[0], c3[1], c4[1], s4[2], c4[2]); // Carry save adder for next three sums
    csa csa4_3(c3[2], c3[3], c4[2], s4[3], c4[3]); // Carry save adder for next three sums

    // Step 6: Stage 5 Reduction (2 to 1 row)
    HA ha5_1(s4[0], s4[1], Y_reg[0], c5[0]); // Half adder for first two sums
    csa csa5_1(s4[2], s4[3], c5[0], Y_reg[1], c5[1]); // Carry save adder for first three sums
    csa csa5_2(c4[0], c4[1], c5[1], Y_reg[2], c5[2]); // Carry save adder for next three sums
    csa csa5_3(c4[2], c4[3], c5[2], Y_reg[3], c5[3]); // Carry save adder for next three sums

    // Step 7: Final Output Formation
    always @(*) begin
        Y_reg = 0; // Clear Y_reg
        // Calculate the final output
        Y_reg[0] = s4[0]; // Assign sum to Y_reg
        Y_reg[1] = s4[1]; // Assign sum to Y_reg
        Y_reg[2] = s4[2]; // Assign sum to Y_reg
        Y_reg[3] = s4[3]; // Assign sum to Y_reg
        Y_reg[4] = c4[0]; // Assign carry to Y_reg
        Y_reg[5] = c4[1]; // Assign carry to Y_reg
        Y_reg[6] = c4[2]; // Assign carry to Y_reg
        Y_reg[7] = c4[3]; // Assign carry to Y_reg
        Y_reg[8] = c5[0]; // Assign carry to Y_reg
        Y_reg[9] = c5[1]; // Assign carry to Y_reg
        Y_reg[10] = c5[2]; // Assign carry to Y_reg
        Y_reg[11] = c5[3]; // Assign carry to Y_reg
        Y_reg[12] = c5[4]; // Assign carry to Y_reg
        Y_reg[13] = c5[5]; // Assign carry to Y_reg
        Y_reg[14] = c5[6]; // Assign carry to Y_reg
        Y_reg[15] = c5[7]; // Assign carry to Y_reg
    end

endmodule