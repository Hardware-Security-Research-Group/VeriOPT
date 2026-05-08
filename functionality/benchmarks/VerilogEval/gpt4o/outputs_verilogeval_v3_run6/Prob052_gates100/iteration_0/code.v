module TopModule(
    input [99:0] in,    // Step 1: Declare the module with a 100-bit input
    output out_and,     // Step 1: Declare the output for the AND operation
    output out_or,      // Step 1: Declare the output for the OR operation
    output out_xor      // Step 1: Declare the output for the XOR operation
);

    // Step 2: Implement the AND operation across all 100 bits of the input
    assign out_and = &in; // Reduction AND operator

    // Step 3: Implement the OR operation across all 100 bits of the input
    assign out_or = |in;  // Reduction OR operator

    // Step 4: Implement the XOR operation across all 100 bits of the input
    assign out_xor = ^in; // Reduction XOR operator

endmodule // Step 5: End the module