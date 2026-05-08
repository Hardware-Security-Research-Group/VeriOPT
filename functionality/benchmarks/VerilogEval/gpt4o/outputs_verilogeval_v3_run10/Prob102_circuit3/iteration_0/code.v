module TopModule (
    input  a,  // Input signal a
    input  b,  // Input signal b
    input  c,  // Input signal c
    input  d,  // Input signal d
    output q   // Output signal q
);

// Step 1: Implement the logic for output q based on the truth table analysis
// q = (b && d) || (b && c) || (a && d) || (a && c);

assign q = (b && d) || (b && c) || (a && d) || (a && c);

endmodule