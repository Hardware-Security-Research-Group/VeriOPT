module TopModule (
    input a,  // Input a
    input b,  // Input b
    input c,  // Input c
    input d,  // Input d
    output q  // Output q
);

// Step 1: Module Declaration
// The module is declared with the inputs and outputs specified in the problem statement.

// Step 2: Logic Implementation
// Implement the logic for q using the simplified boolean expression derived from the truth table.
// q = (c) OR (b)

// Step 3: Assign Output
// Assign the output q based on the logical expression.
assign q = c | b;

endmodule