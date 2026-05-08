module TopModule(
    input [99:0] in,        // 100-bit input
    output out_and,         // Output for 100-input AND gate
    output out_or,          // Output for 100-input OR gate
    output out_xor          // Output for 100-input XOR gate
);

// Step 2: Logic Implementation for Outputs

// Sub-step 2.1: Implement the logic for out_and
// Use reduction AND operator to perform a bitwise AND across all 100 bits of the input
assign out_and = &in;

// Sub-step 2.2: Implement the logic for out_or
// Use reduction OR operator to perform a bitwise OR across all 100 bits of the input
assign out_or = |in;

// Sub-step 2.3: Implement the logic for out_xor
// Use reduction XOR operator to perform a bitwise XOR across all 100 bits of the input
assign out_xor = ^in;

endmodule