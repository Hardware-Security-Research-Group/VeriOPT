// Half Adder (HA) module
module HA(
    input a, b,
    output Sum, Cout
);
    // The Half Adder (HA) module is used to add two bits and produce a sum and a carry.
    assign Sum = a ^ b; // XOR operation to get the sum
    assign Cout = a & b; // AND operation to get the carry
endmodule

// Carry Save Adder (CSA) module
module CSA(
    input A, B, Cin,
    output Y, Cout
);
    // The Carry Save Adder (CSA) module is used to add three bits and produce a sum and a carry.
    assign Y = A ^ B ^ Cin; // XOR operation to get the sum
    assign Cout = (A & B) | (A & Cin) | (B & Cin); // OR operation to get the carry
endmodule

// Dadda Multiplier module
module dadda_mult(
    input [7:0] A,
    input [7:0] B,
    output [15:0] Y
);

// Step 1: Partial Product Generation
wire [7:0] partial_products [7:0];
genvar i, j;
generate
    for (i = 0; i < 8; i++) begin
        for (j = 0; j < 8; j++) begin
            // Generate partial products by multiplying each bit of A with each bit of B
            assign partial_products[i][j] = A[i] & B[j];
        end
    end
endgenerate

// Step 2: Stage 1 - Reduction from 8 to 6 rows
wire [5:0] s1;
wire [5:0] c1;
// Instantiate Half Adders (HAs) and Carry Save Adders (CSAs) for the first reduction stage
HA ha1(partial_products[0][0], partial_products[1][0], s1[0], c1[0]);
HA ha2(partial_products[2][0], partial_products[3][0], s1[1], c1[1]);
HA ha3(partial_products[4][0], partial_products[5][0], s1[2], c1[2]);
CSA csa1(partial_products[6][0], partial_products[7][0], c1[0], s1[3], c1[3]);
CSA csa2(partial_products[0][1], partial_products[1][1], c1[1], s1[4], c1[4]);
CSA csa3(partial_products[2][1], partial_products[3][1], c1[2], s1[5], c1[5]);

// Step 3: Stage 2 - Reduction from 6 to 4 rows
wire [13:0] s2;
wire [13:0] c2;
// Instantiate Half Adders (HAs) and Carry Save Adders (CSAs) for the second reduction stage
HA ha4(s1[0], s1[1], s2[0], c2[0]);
HA ha5(s1[2], s1[3], s2[1], c2[1]);
CSA csa4(s1[4], s1[5], c2[0], s2[2], c2[2]);
CSA csa5(partial_products[0][2], partial_products[1][2], c2[1], s2[3], c2[3]);
CSA csa6(partial_products[2][2], partial_products[3][2], c2[2], s2[4], c2[4]);
CSA csa7(partial_products[4][2], partial_products[5][2], c2[3], s2[5], c2[5]);
CSA csa8(partial_products[6][2], partial_products[7][2], c2[4], s2[6], c2[6]);
CSA csa9(partial_products[0][3], partial_products[1][3], c2[5], s2[7], c2[7]);
CSA csa10(partial_products[2][3], partial_products[3][3], c2[6], s2[8], c2[8]);
CSA csa11(partial_products[4][3], partial_products[5][3], c2[7], s2[9], c2[9]);
CSA csa12(partial_products[6][3], partial_products[7][3], c2[8], s2[10], c2[10]);
CSA csa13(partial_products[0][4], partial_products[1][4], c2[9], s2[11], c2[11]);
CSA csa14(partial_products[2][4], partial_products[3][4], c2[10], s2[12], c2[12]);
CSA csa15(partial_products[4][4], partial_products[5][4], c2[11], s2[13], c2[13]);

// Step 4: Stage 3 - Reduction from 4 to 3 rows
wire [9:0] s3;
wire [9:0] c3;
// Instantiate Half Adders (HAs) and Carry Save Adders (CSAs) for the third reduction stage
HA ha6(s2[0], s2[1], s3[0], c3[0]);
HA ha7(s2[2], s2[3], s3[1], c3[1]);
CSA csa16(s2[4], s2[5], c3[0], s3[2], c3[2]);
CSA csa17(s2[6], s2[7], c3[1], s3[3], c3[3]);
CSA csa18(partial_products[0][5], partial_products[1][5], c3[2], s3[4], c3[4]);
CSA csa19(partial_products[2][5], partial_products[3][5], c3[3], s3[5], c3[5]);
CSA csa20(partial_products[4][5], partial_products[5][5], c3[4], s3[6], c3[6]);
CSA csa21(partial_products[6][5], partial_products[7][5], c3[5], s3[7], c3[7]);
CSA csa22(partial_products[0][6], partial_products[1][6], c3[6], s3[8], c3[8]);
CSA csa23(partial_products[2][6], partial_products[3][6], c3[7], s3[9], c3[9]);

// Step 5: Stage 4 - Reduction from 3 to 2 rows
wire [11:0] s4;
wire [11:0] c4;
// Instantiate Half Adders (HAs) and Carry Save Adders (CSAs) for the fourth reduction stage
HA ha8(s3[0], s3[1], s4[0], c4[0]);
HA ha9(s3[2], s3[3], s4[1], c4[1]);
CSA csa24(s3[4], s3[5], c4[0], s4[2], c4[2]);
CSA csa25(s3[6], s3[7], c4[1], s4[3], c4[3]);
CSA csa26(s3[8], s3[9], c4[2], s4[4], c4[4]);
CSA csa27(partial_products[0][7], partial_products[1][7], c4[3], s4[5], c4[5]);
CSA csa28(partial_products[2][7], partial_products[3][7], c4[4], s4[6], c4[6]);
CSA csa29(partial_products[4][7], partial_products[5][7], c4[5], s4[7], c4[7]);
CSA csa30(partial_products[6][7], partial_products[7][7], c4[6], s4[8], c4[8]);
CSA csa31(partial_products[0][7], partial_products[1][7], c4[7], s4[9], c4[9]);
CSA csa32(partial_products[2][7], partial_products[3][7], c4[8], s4[10], c4[10]);
CSA csa33(partial_products[4][7], partial_products[5][7], c4[9], s4[11], c4[11]);

// Step 6: Stage 5 - Final reduction from 2 to 1 row
wire [15:0] sum;
wire [15:0] carry;
// Instantiate Half Adders (HAs) and Carry Save Adders (CSAs) for the final reduction stage
HA ha10(s4[0], s4[1], sum[0], carry[0]);
CSA csa34(s4[2], s4[3], carry[0], sum[1], carry[1]);
CSA csa35(s4[4], s4[5], carry[1], sum[2], carry[2]);
CSA csa36(s4[6], s4[7], carry[2], sum[3], carry[3]);
CSA csa37(s4[8], s4[9], carry[3], sum[4], carry[4]);
CSA csa38(s4[10], s4[11], carry[4], sum[5], carry[5]);
CSA csa39(carry[0], carry[1], carry[5], sum[6], carry[6]);
CSA csa40(carry[2], carry[3], carry[6], sum[7], carry[7]);
CSA csa41(carry[4], carry[5], carry[7], sum[8], carry[8]);
CSA csa42(carry[6], carry[7], carry[8], sum[9], carry[9]);
CSA csa43(carry[0], carry[1], carry[9], sum[10], carry[10]);
CSA csa44(carry[2], carry[3], carry[10], sum[11], carry[11]);
CSA csa45(carry[4], carry[5], carry[11], sum[12], carry[12]);
CSA csa46(carry[6], carry[7], carry[12], sum[13], carry[13]);
CSA csa47(carry[8], carry[9], carry[13], sum[14], carry[14]);
CSA csa48(carry[10], carry[11], carry[14], sum[15], carry[15]);

// Fix: Assign the final product by adding the sum and carry
reg [15:0] temp;
always @(*) begin
    temp = sum + carry; // Fix: Use a temporary register to hold the result
end
assign Y = temp; // Fix: Assign the final product from the temporary register

endmodule