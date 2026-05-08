// 4-bit Carry Lookahead Adder (CLA) Module
module cla_4bit(
    input [3:0] A,
    input [3:0] B,
    input cin,
    output [3:0] sum,
    output cout
);
    // Step 3: Implement the 4-bit CLA logic
    wire [3:0] G, P;          // Generate and Propagate signals
    wire [3:0] carry;         // Internal carry signals

    // Generate and Propagate calculations
    assign G = A & B;         // Generate: G[i] = A[i] & B[i]
    assign P = A | B;         // Propagate: P[i] = A[i] | B[i]

    // Carry Lookahead Logic
    assign carry[0] = cin;
    assign carry[1] = G[0] | (P[0] & carry[0]);
    assign carry[2] = G[1] | (P[1] & G[0]) | (P[1] & P[0] & carry[0]);
    assign carry[3] = G[2] | (P[2] & G[1]) | (P[2] & P[1] & G[0]) | (P[2] & P[1] & P[0] & carry[0]);
    assign cout = G[3] | (P[3] & G[2]) | (P[3] & P[2] & G[1]) | (P[3] & P[2] & P[1] & G[0]) | (P[3] & P[2] & P[1] & P[0] & carry[0]);

    // Sum calculation
    assign sum = A ^ B ^ carry; // Sum: sum[i] = A[i] ^ B[i] ^ carry[i]
endmodule

// 32-bit Ripple Carry Adder with 4-bit CLA
module rca_32bit_4bit_cla(
    input [31:0] A,
    input [31:0] B,
    input cin,
    output [31:0] sum,
    output cout
);
    // Step 1: Declare the module with specified input and output ports

    // Step 2: Define internal signals for carries between segments
    wire [8:0] carry; // Carry signals between segments
    assign carry[0] = cin; // Initialize with input carry

    // Step 4: Instantiate the 4-bit CLA Blocks
    cla_4bit cla0 (.A(A[3:0]), .B(B[3:0]), .cin(carry[0]), .sum(sum[3:0]), .cout(carry[1]));
    cla_4bit cla1 (.A(A[7:4]), .B(B[7:4]), .cin(carry[1]), .sum(sum[7:4]), .cout(carry[2]));
    cla_4bit cla2 (.A(A[11:8]), .B(B[11:8]), .cin(carry[2]), .sum(sum[11:8]), .cout(carry[3]));
    cla_4bit cla3 (.A(A[15:12]), .B(B[15:12]), .cin(carry[3]), .sum(sum[15:12]), .cout(carry[4]));
    cla_4bit cla4 (.A(A[19:16]), .B(B[19:16]), .cin(carry[4]), .sum(sum[19:16]), .cout(carry[5]));
    cla_4bit cla5 (.A(A[23:20]), .B(B[23:20]), .cin(carry[5]), .sum(sum[23:20]), .cout(carry[6]));
    cla_4bit cla6 (.A(A[27:24]), .B(B[27:24]), .cin(carry[6]), .sum(sum[27:24]), .cout(carry[7]));
    cla_4bit cla7 (.A(A[31:28]), .B(B[31:28]), .cin(carry[7]), .sum(sum[31:28]), .cout(cout));

    // Step 6: Connect sum outputs from each CLA block to form the 32-bit sum
    // (Already done in the instantiation step above)

    // Step 5, 7: Manage Carry Propagation and ensure combinational logic
    // (Already managed by using carry signals and no clock dependencies)

endmodule