module TopModule(
    input [2:0] a,          // 3-bit input vector a
    input [2:0] b,          // 3-bit input vector b
    output [2:0] out_or_bitwise, // 3-bit output for bitwise OR of a and b
    output out_or_logical,  // 1-bit output for logical OR of a and b
    output [5:0] out_not    // 6-bit output for NOT operation
);

// Step 2: Perform Bitwise OR Operation
// Compute bitwise OR of a and b
assign out_or_bitwise = a | b;

// Step 3: Perform Logical OR Operation
// Compute logical OR of a and b (checks if any bit in a or b is 1)
assign out_or_logical = |(a | b);

// Step 4: Compute Bitwise NOT Operation
// Compute bitwise NOT of a and b, and concatenate the results
// Place NOT of b in the upper half and NOT of a in the lower half of out_not
assign out_not = {~b, ~a};

endmodule