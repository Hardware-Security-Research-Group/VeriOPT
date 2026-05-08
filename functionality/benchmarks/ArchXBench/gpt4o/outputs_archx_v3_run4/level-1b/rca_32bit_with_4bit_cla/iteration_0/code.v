// 4-bit Carry Lookahead Adder Module
module cla_4bit(
    input [3:0] A,
    input [3:0] B,
    input cin,
    output [3:0] sum,
    output cout
);
    wire [3:0] P, G; // Propagate and Generate signals
    wire [4:0] carry; // Carry signals

    // Initial carry-in assignment
    assign carry[0] = cin;

    // Generate and Propagate logic
    assign P = A ^ B; // Propagate
    assign G = A & B; // Generate

    // Carry-out calculations
    assign carry[1] = G[0] | (P[0] & carry[0]);
    assign carry[2] = G[1] | (P[1] & carry[1]);
    assign carry[3] = G[2] | (P[2] & carry[2]);
    assign carry[4] = G[3] | (P[3] & carry[3]);

    // Sum calculation
    assign sum = P ^ carry[3:0];

    // Final carry-out
    assign cout = carry[4];
endmodule

// 32-bit Ripple Carry Adder with 4-bit CLA
module rca_32bit_4bit_cla(
    input [31:0] A,
    input [31:0] B,
    input cin,
    output [31:0] sum,
    output cout
);
    wire [7:0] carry; // Internal carry wires for each 4-bit segment

    // Initial carry-in assignment
    assign carry[0] = cin;

    // Instantiate 4-bit CLA blocks for each segment
    cla_4bit cla0 (.A(A[3:0]), .B(B[3:0]), .cin(carry[0]), .sum(sum[3:0]), .cout(carry[1]));
    cla_4bit cla1 (.A(A[7:4]), .B(B[7:4]), .cin(carry[1]), .sum(sum[7:4]), .cout(carry[2]));
    cla_4bit cla2 (.A(A[11:8]), .B(B[11:8]), .cin(carry[2]), .sum(sum[11:8]), .cout(carry[3]));
    cla_4bit cla3 (.A(A[15:12]), .B(B[15:12]), .cin(carry[3]), .sum(sum[15:12]), .cout(carry[4]));
    cla_4bit cla4 (.A(A[19:16]), .B(B[19:16]), .cin(carry[4]), .sum(sum[19:16]), .cout(carry[5]));
    cla_4bit cla5 (.A(A[23:20]), .B(B[23:20]), .cin(carry[5]), .sum(sum[23:20]), .cout(carry[6]));
    cla_4bit cla6 (.A(A[27:24]), .B(B[27:24]), .cin(carry[6]), .sum(sum[27:24]), .cout(carry[7]));
    cla_4bit cla7 (.A(A[31:28]), .B(B[31:28]), .cin(carry[7]), .sum(sum[31:28]), .cout(cout));

    // Output assignment is handled automatically by the instance outputs
endmodule