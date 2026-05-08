module TopModule (
    input  a,
    input  b,
    input  c,
    input  d,
    output q
);

    // Step 2 - Implement Logic:
    // Derive output q based on the logic function q = c | (b & ~c).
    // This implements the truth table provided in the prompt.
    assign q = c | (b & ~c);

endmodule