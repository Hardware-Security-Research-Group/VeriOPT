module TopModule (
    input  [2:0] a,              // 3-bit input vector a
    input  [2:0] b,              // 3-bit input vector b
    output [2:0] out_or_bitwise, // 3-bit output for bitwise OR
    output       out_or_logical, // 1-bit output for logical OR
    output [5:0] out_not         // 6-bit output for NOT operation
);

// Step 2: Implement Bitwise OR Operation
// Compute the bitwise OR of a and b
assign out_or_bitwise = a | b;

// Step 3: Implement Logical OR Operation
// Compute the logical OR of a and b
assign out_or_logical = |(a | b); // Using reduction OR to get a single bit result

// Step 4: Implement NOT Operation
// Compute the bitwise NOT of b and assign to upper half of out_not (bits [5:3])
// Compute the bitwise NOT of a and assign to lower half of out_not (bits [2:0])
assign out_not = {~b, ~a};

endmodule