// 4-bit Carry Lookahead Adder (CLA) Module
module cla_4bit(
    input [3:0] a,       // 4-bit input A
    input [3:0] b,       // 4-bit input B
    input c_in,          // Carry-in for the 4-bit block
    output [3:0] sum,    // 4-bit sum output
    output c_out         // Carry-out for the 4-bit block
);
    wire [3:0] p, g;     // Propagate and generate signals
    wire [3:0] carry;    // Internal carry signals for CLA logic

    // Propagate and generate calculation
    assign p = a ^ b;
    assign g = a & b;

    // Carry calculation using CLA logic
    assign carry[0] = c_in;
    assign carry[1] = g[0] | (p[0] & carry[0]);
    assign carry[2] = g[1] | (p[1] & carry[1]);
    assign carry[3] = g[2] | (p[2] & carry[2]);
    assign c_out = g[3] | (p[3] & carry[3]);

    // Sum calculation
    assign sum = p ^ carry;
endmodule

// 32-bit Ripple Carry Adder with 4-bit CLA Modules
module rca_32bit_4bit_cla(
    input [31:0] A,   // First 32-bit operand
    input [31:0] B,   // Second 32-bit operand
    input cin,        // Initial carry-in
    output [31:0] sum, // 32-bit sum output
    output cout       // Final carry-out
);

    // Step 2: Define Internal Signals
    wire [7:0] carry; // Internal carry signals between 4-bit CLA blocks

    // Step 4 & 5: Partition the 32-bit Adder into 4-bit Segments and Connect CLA Blocks
    // Instantiate 8 instances of the 4-bit CLA block
    cla_4bit cla0 (.a(A[3:0]),   .b(B[3:0]),   .c_in(cin),     .sum(sum[3:0]),   .c_out(carry[0]));
    cla_4bit cla1 (.a(A[7:4]),   .b(B[7:4]),   .c_in(carry[0]), .sum(sum[7:4]),   .c_out(carry[1]));
    cla_4bit cla2 (.a(A[11:8]),  .b(B[11:8]),  .c_in(carry[1]), .sum(sum[11:8]),  .c_out(carry[2]));
    cla_4bit cla3 (.a(A[15:12]), .b(B[15:12]), .c_in(carry[2]), .sum(sum[15:12]), .c_out(carry[3]));
    cla_4bit cla4 (.a(A[19:16]), .b(B[19:16]), .c_in(carry[3]), .sum(sum[19:16]), .c_out(carry[4]));
    cla_4bit cla5 (.a(A[23:20]), .b(B[23:20]), .c_in(carry[4]), .sum(sum[23:20]), .c_out(carry[5]));
    cla_4bit cla6 (.a(A[27:24]), .b(B[27:24]), .c_in(carry[5]), .sum(sum[27:24]), .c_out(carry[6]));
    cla_4bit cla7 (.a(A[31:28]), .b(B[31:28]), .c_in(carry[6]), .sum(sum[31:28]), .c_out(cout)); // Step 7: Assign the Final Carry-out

    // Step 6: Combine the Segment Results
    // Already combined through the sum outputs of each CLA block

    // Step 8: Ensure Propagation Delay Minimization
    // Achieved by using CLA logic for each 4-bit segment

    // Step 9: Document the Design and Timing Characteristics
    // Comments included in the code to explain the design

    // Step 10: Verify the Design through Simulation
    // To be done separately with a testbench

endmodule