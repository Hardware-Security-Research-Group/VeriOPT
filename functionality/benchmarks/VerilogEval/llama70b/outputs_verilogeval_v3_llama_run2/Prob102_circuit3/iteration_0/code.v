module TopModule(
    input  a,
    input  b,
    input  c,
    input  d,
    output q
);

// Step 1: Determine the logic for q when a is 0
// If b is 0, q should be 0
// If b is 1, q should be 1 if d is 1 or c is 1
// Step 2: Determine the logic for q when a is 1
// q should be 1 if d is 1 or c is 1, regardless of the value of b
// Step 3: Combine the logic for q using Boolean operators
// Use AND, OR, and NOT operators to combine the conditions for q
// Step 4: Write the Verilog code for the combinational circuit
// Use the assign statement to define the logic for q based on the inputs a, b, c, and d
assign q = ((~a & b & (c | d)) | (a & (c | d)));

endmodule