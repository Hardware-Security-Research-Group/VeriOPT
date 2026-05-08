module TopModule(
    input [2:0] a, 
    input [2:0] b, 
    output [2:0] out_or_bitwise, 
    output out_or_logical, 
    output [5:0] out_not
);

// Step 1: Declare the module TopModule with the specified interface
// (This is already done in the module declaration above)

// Step 2: Compute the bitwise-OR of the two input vectors
// Use the bitwise-OR operator (|) to compute the bitwise-OR of a and b
assign out_or_bitwise = a | b; // Step 2: Compute the bitwise-OR

// Step 3: Compute the logical-OR of the two input vectors
// Use the logical-OR operator (||) to compute the logical-OR of a and b
// We need to check if either a or b has at least one bit set to 1
assign out_or_logical = (a != 3'b0) || (b != 3'b0); // Step 3: Compute the logical-OR

// Step 4: Compute the inverse (NOT) of both input vectors
// Use the bitwise-NOT operator (~) to compute the inverse of a and b
// Assign the inverse of b to the upper half of out_not (bits [5:3])
// Assign the inverse of a to the lower half of out_not (bits [2:0])
assign out_not = {~b, ~a}; // Step 4: Compute the inverse of a and b

// Step 5: Combine the results and assign them to the output ports
// This is already done in the above steps

endmodule