module TopModule (
    input [99:0] in,     // Step 2: Declare a 100-bit input vector
    output out_and,      // Step 2: Declare the output for the AND operation
    output out_or,       // Step 2: Declare the output for the OR operation
    output out_xor       // Step 2: Declare the output for the XOR operation
);

    // Step 3: Implement AND logic across all 100 bits of the input vector
    assign out_and = &in;

    // Step 4: Implement OR logic across all 100 bits of the input vector
    assign out_or = |in;

    // Step 5: Implement XOR logic across all 100 bits of the input vector
    assign out_xor = ^in;

endmodule