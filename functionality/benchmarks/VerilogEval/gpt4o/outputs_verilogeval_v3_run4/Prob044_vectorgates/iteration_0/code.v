module TopModule (
    input [2:0] a,              // 3-bit input vector 'a'
    input [2:0] b,              // 3-bit input vector 'b'
    output [2:0] out_or_bitwise, // 3-bit output for bitwise OR of 'a' and 'b'
    output out_or_logical,      // 1-bit output for logical OR of 'a' and 'b'
    output [5:0] out_not        // 6-bit output for bitwise NOT of 'a' and 'b'
);

// Step 2: Bitwise OR Operation
// Compute the bitwise OR of inputs 'a' and 'b' and assign to 'out_or_bitwise'
assign out_or_bitwise = a | b;

// Step 3: Logical OR Operation
// Compute the logical OR of inputs 'a' and 'b'
// If any bit in 'a' or 'b' is 1, 'out_or_logical' is set to 1
assign out_or_logical = (|a) | (|b);

// Step 4: Bitwise NOT Operation
// Compute the bitwise NOT of 'a' and assign to the lower half of 'out_not'
assign out_not[2:0] = ~a;

// Compute the bitwise NOT of 'b' and assign to the upper half of 'out_not'
assign out_not[5:3] = ~b;

endmodule