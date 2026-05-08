module TopModule(
    input [2:0] a,
    input [2:0] b,
    output [2:0] out_or_bitwise,
    output out_or_logical,
    output [5:0] out_not
);

// Step 1: Define the module interface
// (Already defined in the module declaration above)

// Step 2: Compute the bitwise-OR of the two vectors
// Use the bitwise-OR operator (|) to compute the bitwise-OR of a and b
assign out_or_bitwise = a | b; // Implementing Step 2: Compute the bitwise-OR

// Step 3: Compute the logical-OR of the two vectors
// Use the logical-OR operator (||) to compute the logical-OR of a and b
// Since a and b are vectors, we need to check if any bit is high
// We can use the | operator and then check if the result is non-zero
assign out_or_logical = (a | b)!= 0; // Implementing Step 3: Compute the logical-OR

// Step 4: Compute the inverse (NOT) of both vectors
// Use the bitwise-NOT operator (~) to compute the inverse of a and b
// Assign the inverse of b to the upper half of out_not (bits [5:3])
// Assign the inverse of a to the lower half of out_not (bits [2:0])
assign out_not = {~b, ~a}; // Implementing Step 4: Compute the inverse (NOT) of both vectors

// Step 5: Implement the logic
// All logic has been implemented using continuous assignments above

endmodule