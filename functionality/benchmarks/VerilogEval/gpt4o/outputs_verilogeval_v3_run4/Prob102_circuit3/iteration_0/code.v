module TopModule (
    input a,      // Step 1: Declare input a
    input b,      // Step 1: Declare input b
    input c,      // Step 1: Declare input c
    input d,      // Step 1: Declare input d
    output q      // Step 1: Declare output q
);

// Step 2: Implement the logic equation
// The logic equation derived from the truth table: q = (b & d) | (a & (c | d))
assign q = (b & d) | (a & (c | d));

endmodule