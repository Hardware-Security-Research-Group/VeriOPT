module TopModule (
    input [99:0] in,       // Step 1: Define the 100-bit wide input port
    output out_and,        // Step 2: Define the output port for the AND operation
    output out_or,         // Step 2: Define the output port for the OR operation
    output out_xor         // Step 2: Define the output port for the XOR operation
);

    // Step 3: Implement the AND logic using a reduction AND operation
    assign out_and = &in;  // Reduction AND operation across all 100 bits of 'in'

    // Step 4: Implement the OR logic using a reduction OR operation
    assign out_or = |in;   // Reduction OR operation across all 100 bits of 'in'

    // Step 5: Implement the XOR logic using a reduction XOR operation
    assign out_xor = ^in;  // Reduction XOR operation across all 100 bits of 'in'

endmodule // Step 6: End of module