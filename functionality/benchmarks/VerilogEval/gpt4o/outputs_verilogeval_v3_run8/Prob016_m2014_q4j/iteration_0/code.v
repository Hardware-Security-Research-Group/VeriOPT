// Define a helper module for a full adder
module FullAdder(
    input a,        // Input bit from x
    input b,        // Input bit from y
    input cin,      // Carry input
    output sum,     // Sum output
    output cout     // Carry output
);
    assign sum = a ^ b ^ cin;    // Sum is XOR of all inputs
    assign cout = (a & b) | (b & cin) | (a & cin); // Carry out
endmodule

// Main module definition for TopModule
module TopModule(
    input  [3:0] x,   // 4-bit input x
    input  [3:0] y,   // 4-bit input y
    output [4:0] sum  // 5-bit output sum including overflow
);

// Step 2: Internal Signal Declaration
wire c1, c2, c3, c4; // Internal carry wires

// Step 3: Full Adder Implementation
// Full adder for the least significant bit
FullAdder fa0 (
    .a(x[0]),
    .b(y[0]),
    .cin(1'b0),  // Initial carry-in is 0
    .sum(sum[0]),
    .cout(c1)
);

// Full adder for the second bit
FullAdder fa1 (
    .a(x[1]),
    .b(y[1]),
    .cin(c1),
    .sum(sum[1]),
    .cout(c2)
);

// Full adder for the third bit
FullAdder fa2 (
    .a(x[2]),
    .b(y[2]),
    .cin(c2),
    .sum(sum[2]),
    .cout(c3)
);

// Full adder for the most significant bit
FullAdder fa3 (
    .a(x[3]),
    .b(y[3]),
    .cin(c3),
    .sum(sum[3]),
    .cout(c4)
);

// Step 5: Output Assignment
assign sum[4] = c4; // Assign overflow to the most significant bit

endmodule