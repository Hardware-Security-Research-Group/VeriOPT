module TopModule(
    input [2:0] a,
    input [2:0] b,
    output [2:0] out_or_bitwise,
    output out_or_logical,
    output [5:0] out_not
);

// Step 1: Declare the module and its ports
// (already done in the module declaration)

// Step 2: Compute the bitwise-OR of the two vectors
// Use the bitwise-OR operator (|) to compute the bitwise-OR of a and b
assign out_or_bitwise = a | b; // Implementation of Step 2

// Step 3: Compute the logical-OR of the two vectors
// Use the logical-OR operator (||) to compute the logical-OR of a and b
// We need to check if any bit of a or b is 1
wire a_or_b;
assign a_or_b = (a[0] || a[1] || a[2]) || (b[0] || b[1] || b[2]);
assign out_or_logical = a_or_b; // Implementation of Step 3

// Step 4: Compute the inverse (NOT) of both vectors
// Use the bitwise-NOT operator (~) to compute the inverse of a and b
wire [2:0] not_a;
wire [2:0] not_b;
assign not_a = ~a; // Inverse of a
assign not_b = ~b; // Inverse of b

// Step 5: Combine the results and assign to output ports
// Assign the inverse of b to the upper half of out_not (bits [5:3])
// Assign the inverse of a to the lower half of out_not (bits [2:0])
assign out_not = {not_b, not_a}; // Implementation of Step 4 and 5

endmodule