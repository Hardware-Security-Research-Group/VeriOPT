// Step 1: Module Declaration
module TopModule (
    input [3:0] in,       // Step 2: Define 4-bit input vector
    output out_and,       // Step 2: Define 1-bit output for AND gate
    output out_or,        // Step 2: Define 1-bit output for OR gate
    output out_xor        // Step 2: Define 1-bit output for XOR gate
);

    // Step 3: Implement 4-input AND gate
    assign out_and = &in; // Perform bitwise AND on all bits of 'in' and assign to 'out_and'

    // Step 3: Implement 4-input OR gate
    assign out_or = |in;  // Perform bitwise OR on all bits of 'in' and assign to 'out_or'

    // Step 3: Implement 4-input XOR gate
    assign out_xor = ^in; // Perform bitwise XOR on all bits of 'in' and assign to 'out_xor'

endmodule // Step 4: End Module