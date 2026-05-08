module TopModule(
    input [2:0] a,
    input [2:0] b,
    output [2:0] out_or_bitwise,
    output out_or_logical,
    output [5:0] out_not
);

// Step 1: Declare the module TopModule with the given interface
// (already done in the module declaration above)

// Step 2: Compute the bitwise-OR of the two input vectors
// Using the bitwise-OR operator (|) to compute the bitwise-OR of a and b
assign out_or_bitwise = a | b; // Step 2: Assign the result to out_or_bitwise

// Step 3: Compute the logical-OR of the two input vectors
// Using the logical-OR operator (||) to compute the logical-OR of a and b
assign out_or_logical = (a != 3'b000) || (b != 3'b000); // Step 3: Assign the result to out_or_logical

// Step 4: Compute the inverse (NOT) of both input vectors
// Using the bitwise-NOT operator (~) to compute the inverse of a and b
// Assign the inverse of b to the upper half of out_not (bits [5:3])
// Assign the inverse of a to the lower half of out_not (bits [2:0])
assign out_not = {~b, ~a}; // Step 4: Assign the inverse of b and a to out_not

// Step 5: Combine the results and assign them to the output ports
// (already done in the above steps)

endmodule