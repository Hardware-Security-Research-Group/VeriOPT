module TopModule(
    input a,
    input b,
    input c,
    input d,
    output out
);

    // Step 1: Declare the module with input and output ports
    // Inputs: a, b, c, d (all 1-bit)
    // Output: out (1-bit)

    // Step 2: Implement the logic using the simplified Boolean expression
    // The simplified Boolean expression from the Karnaugh map is:
    // out = c XOR d XOR a XOR b

    assign out = c ^ d ^ a ^ b;

    // Step 3: The logic implementation is complete with the assign statement above

endmodule