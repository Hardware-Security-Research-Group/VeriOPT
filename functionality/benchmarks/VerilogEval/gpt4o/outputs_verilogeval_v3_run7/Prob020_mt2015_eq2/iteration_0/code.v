module TopModule (
    input [1:0] A, // Step 2: Define input port A as a 2-bit vector
    input [1:0] B, // Step 2: Define input port B as a 2-bit vector
    output wire z  // Step 2: Define output port z as a 1-bit wire
);

// Step 3: Implement Equality Comparison
// Compare the 2-bit inputs A and B for equality
assign z = (A == B) ? 1'b1 : 1'b0; // Step 4: Assign the result of the comparison to the output z

endmodule