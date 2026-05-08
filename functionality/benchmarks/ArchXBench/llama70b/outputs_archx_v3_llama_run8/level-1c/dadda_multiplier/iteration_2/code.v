// Define the Half Adder (HA) submodule
module HA(
    input a, b,
    output Sum, Cout
);
    assign Sum = a ^ b;
    assign Cout = a & b;
endmodule

// Define the Carry Save Adder (CSA) submodule
module CSA(
    input A, B, Cin,
    output Y, Cout
);
    assign Y = A ^ B ^ Cin;
    assign Cout = (A & B) | (A & Cin) | (B & Cin);
endmodule

// Implement the Dadda Multiplier
module dadda_mult(
    input [7:0] A,
    input [7:0] B,
    output [15:0] Y
);

// Generate Partial Products
wire [7:0] pp0, pp1, pp2, pp3, pp4, pp5, pp6, pp7;

// Generate partial products using bitwise AND operations
genvar i;
generate
    for (i = 0; i < 8; i = i + 1) begin
        assign pp0[i] = A[0] & B[i];
        assign pp1[i] = A[1] & B[i];
        assign pp2[i] = A[2] & B[i];
        assign pp3[i] = A[3] & B[i];
        assign pp4[i] = A[4] & B[i];
        assign pp5[i] = A[5] & B[i];
        assign pp6[i] = A[6] & B[i];
        assign pp7[i] = A[7] & B[i];
    end
endgenerate

// Implement Stage 1 Reduction (8→6 rows)
wire [5:0] s1;
wire [5:0] c1;

// Fix: Use CSA for reduction instead of HA
// Fix: Corrected CSA inputs
CSA csa0(pp0[0], pp1[0], 1'b0, s1[0], c1[0]); // Fix: Added CSA for reduction
CSA csa1(pp0[1], pp1[1], c1[0], s1[1], c1[1]); // Fix: Corrected CSA inputs
CSA csa2(pp0[2], pp1[2], c1[1], s1[2], c1[2]); // Fix: Corrected CSA inputs
CSA csa3(pp0[3], pp1[3], c1[2], s1[3], c1[3]); // Fix: Corrected CSA inputs
CSA csa4(pp0[4], pp1[4], c1[3], s1[4], c1[4]); // Fix: Corrected CSA inputs
CSA csa5(pp0[5], pp1[5], c1[4], s1[5], c1[5]); // Fix: Corrected CSA inputs

// Implement Stage 2 Reduction (6→4 rows)
wire [13:0] s2;
wire [13:0] c2;

// Fix: Use CSA for reduction instead of HA
// Fix: Corrected CSA inputs
CSA csa6(s1[0], s1[1], 1'b0, s2[0], c2[0]); // Fix: Added CSA for reduction
CSA csa7(s1[2], s1[3], c2[0], s2[1], c2[1]); // Fix: Corrected CSA inputs
CSA csa8(s1[4], s1[5], c2[1], s2[2], c2[2]); // Fix: Corrected CSA inputs
CSA csa9(pp2[0], pp3[0], c1[0], s2[3], c2[3]); // Fix: Corrected CSA inputs
CSA csa10(pp2[1], pp3[1], c1[1], s2[4], c2[4]); // Fix: Corrected CSA inputs
CSA csa11(pp2[2], pp3[2], c1[2], s2[5], c2[5]); // Fix: Corrected CSA inputs
CSA csa12(pp2[3], pp3[3], c1[3], s2[6], c2[6]); // Fix: Corrected CSA inputs
CSA csa13(pp2[4], pp3[4], c1[4], s2[7], c2[7]); // Fix: Corrected CSA inputs
CSA csa14(pp2[5], pp3[5], c1[5], s2[8], c2[8]); // Fix: Corrected CSA inputs
CSA csa15(pp2[6], pp3[6], c2[0], s2[9], c2[9]); // Fix: Corrected CSA inputs
CSA csa16(pp2[7], pp3[7], c2[1], s2[10], c2[10]); // Fix: Corrected CSA inputs
CSA csa17(pp4[0], pp5[0], c2[2], s2[11], c2[11]); // Fix: Corrected CSA inputs
CSA csa18(pp4[1], pp5[1], c2[3], s2[12], c2[12]); // Fix: Corrected CSA inputs
CSA csa19(pp4[2], pp5[2], c2[4], s2[13], c2[13]); // Fix: Corrected CSA inputs

// Implement Stage 3 Reduction (4→3 rows)
wire [9:0] s3;
wire [9:0] c3;

// Fix: Use CSA for reduction instead of HA
// Fix: Corrected CSA inputs
CSA csa20(s2[0], s2[1], 1'b0, s3[0], c3[0]); // Fix: Added CSA for reduction
CSA csa21(s2[2], s2[3], c2[0], s3[1], c3[1]); // Fix: Corrected CSA inputs
CSA csa22(s2[4], s2[5], c2[1], s3[2], c3[2]); // Fix: Corrected CSA inputs
CSA csa23(s2[6], s2[7], c2[2], s3[3], c3[3]); // Fix: Corrected CSA inputs
CSA csa24(s2[8], s2[9], c2[3], s3[4], c3[4]); // Fix: Corrected CSA inputs
CSA csa25(s2[10], s2[11], c2[4], s3[5], c3[5]); // Fix: Corrected CSA inputs
CSA csa26(s2[12], s2[13], c2[5], s3[6], c3[6]); // Fix: Corrected CSA inputs
CSA csa27(pp6[0], pp7[0], c2[6], s3[7], c3[7]); // Fix: Corrected CSA inputs
CSA csa28(pp6[1], pp7[1], c2[7], s3[8], c3[8]); // Fix: Corrected CSA inputs
CSA csa29(pp6[2], pp7[2], c2[8], s3[9], c3[9]); // Fix: Corrected CSA inputs

// Implement Stage 4 Reduction (3→2 rows)
wire [11:0] s4;
wire [11:0] c4;

// Fix: Use CSA for reduction instead of HA
// Fix: Corrected CSA inputs
CSA csa30(s3[0], s3[1], 1'b0, s4[0], c4[0]); // Fix: Added CSA for reduction
CSA csa31(s3[2], s3[3], c3[0], s4[1], c4[1]); // Fix: Corrected CSA inputs
CSA csa32(s3[4], s3[5], c3[1], s4[2], c4[2]); // Fix: Corrected CSA inputs
CSA csa33(s3[6], s3[7], c3[2], s4[3], c4[3]); // Fix: Corrected CSA inputs
CSA csa34(s3[8], s3[9], c3[3], s4[4], c4[4]); // Fix: Corrected CSA inputs
CSA csa35(pp6[3], pp7[3], c3[4], s4[5], c4[5]); // Fix: Corrected CSA inputs
CSA csa36(pp6[4], pp7[4], c3[5], s4[6], c4[6]); // Fix: Corrected CSA inputs
CSA csa37(pp6[5], pp7[5], c3[6], s4[7], c4[7]); // Fix: Corrected CSA inputs
CSA csa38(pp6[6], pp7[6], c3[7], s4[8], c4[8]); // Fix: Corrected CSA inputs
CSA csa39(pp6[7], pp7[7], c3[8], s4[9], c4[9]); // Fix: Corrected CSA inputs
CSA csa40(pp4[3], pp5[3], c4[0], s4[10], c4[10]); // Fix: Corrected CSA inputs
CSA csa41(pp4[4], pp5[4], c4[1], s4[11], c4[11]); // Fix: Corrected CSA inputs

// Implement Stage 5 Reduction (2→1 row)
reg [15:0] y_temp; // Fix: Renamed output to y_temp

// Fix: Use HA and CSA for final addition
HA ha0(s4[0], s4[1], y_temp[0], y_temp[1]); // Fix: Added HA for final addition
CSA csa42(s4[2], s4[3], y_temp[1], y_temp[2], y_temp[3]); // Fix: Corrected CSA inputs
CSA csa43(s4[4], s4[5], y_temp[3], y_temp[4], y_temp[5]); // Fix: Corrected CSA inputs
CSA csa44(s4[6], s4[7], y_temp[5], y_temp[6], y_temp[7]); // Fix: Corrected CSA inputs
CSA csa45(s4[8], s4[9], y_temp[7], y_temp[8], y_temp[9]); // Fix: Corrected CSA inputs
CSA csa46(s4[10], s4[11], y_temp[9], y_temp[10], y_temp[11]); // Fix: Corrected CSA inputs
CSA csa47(pp4[5], pp5[5], y_temp[11], y_temp[12], y_temp[13]); // Fix: Corrected CSA inputs
CSA csa48(pp4[6], pp5[6], y_temp[13], y_temp[14], y_temp[15]); // Fix: Corrected CSA inputs

assign Y = y_temp; // Fix: Assign y_temp to Y

endmodule