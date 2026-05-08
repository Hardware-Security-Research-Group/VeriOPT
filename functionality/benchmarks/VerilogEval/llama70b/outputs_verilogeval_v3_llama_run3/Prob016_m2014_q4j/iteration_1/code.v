// Define the full adder module
// This module was previously defined inside the TopModule, which was causing the error
// We have moved it to the top level to fix the issue
module full_adder(
    input a,  // input bit a
    input b,  // input bit b
    input cin,  // input carry bit
    output sum,  // output sum bit
    output cout  // output carry bit
);
    // Calculate sum using XOR operation
    assign sum = a ^ b ^ cin;
    // Calculate carry using AND and OR operations
    assign cout = (a & b) | (a & cin) | (b & cin);
endmodule

// Define the TopModule
module TopModule(
    input [3:0] x,  // 4-bit input x
    input [3:0] y,  // 4-bit input y
    output [4:0] sum  // 5-bit output sum
);
    // Declare wires for carry bits
    wire c0, c1, c2, c3;

    // Instantiate full adder for least significant bit
    // We use 1'b0 as the initial carry input
    full_adder fa0(x[0], y[0], 1'b0, sum[0], c0);

    // Instantiate full adder for second least significant bit
    // We use the carry output from the previous full adder as the carry input
    full_adder fa1(x[1], y[1], c0, sum[1], c1);

    // Instantiate full adder for third least significant bit
    full_adder fa2(x[2], y[2], c1, sum[2], c2);

    // Instantiate full adder for most significant bit
    full_adder fa3(x[3], y[3], c2, sum[3], c3);

    // Assign overflow bit to most significant bit of sum output
    assign sum[4] = c3;
endmodule