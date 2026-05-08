module TopModule (
    input [99:0] in,  // Step 1a: Declare a 100-bit input bus
    output out_and,   // Step 1b: Declare a single-bit output for AND operation
    output out_or,    // Step 1b: Declare a single-bit output for OR operation
    output out_xor    // Step 1b: Declare a single-bit output for XOR operation
);

    // Step 2a: Implement the logic for the 100-input AND gate
    assign out_and = &in;  // Perform bitwise AND reduction operation on the input bus

    // Step 2b: Implement the logic for the 100-input OR gate
    assign out_or = |in;   // Perform bitwise OR reduction operation on the input bus

    // Step 2c: Implement the logic for the 100-input XOR gate
    assign out_xor = ^in;  // Perform bitwise XOR reduction operation on the input bus

    // Step 3a: The above assign statements directly connect the results to the outputs

endmodule