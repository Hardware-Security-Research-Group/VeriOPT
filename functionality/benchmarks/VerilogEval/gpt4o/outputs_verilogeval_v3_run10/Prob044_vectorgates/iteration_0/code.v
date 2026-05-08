// Step 1: Declare the module and its ports
module TopModule (
    input [2:0] a,             // 3-bit input vector a
    input [2:0] b,             // 3-bit input vector b
    output [2:0] out_or_bitwise, // 3-bit output for bitwise OR
    output out_or_logical,     // 1-bit output for logical OR
    output [5:0] out_not       // 6-bit output for NOT operations
);

// Step 2: Implement the Bitwise OR
// Compute the bitwise OR of inputs a and b
assign out_or_bitwise = a | b;

// Step 3: Implement the Logical OR
// Compute the logical OR of inputs a and b
assign out_or_logical = |(a | b); // Reducing OR operation for logical OR

// Step 4: Implement the NOT operation
// Compute the inverse (NOT) of input a and b
// Assign the inverse of b to the upper half of out_not (bits [5:3])
assign out_not[5:3] = ~b;
// Assign the inverse of a to the lower half of out_not (bits [2:0])
assign out_not[2:0] = ~a;

endmodule