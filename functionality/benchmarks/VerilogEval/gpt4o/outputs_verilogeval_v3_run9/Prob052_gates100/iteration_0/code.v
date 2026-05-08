module TopModule (
    input [99:0] in,    // Step 1: Declare the 100-bit input vector
    output out_and,     // Step 1: Declare the output for the 100-input AND gate
    output out_or,      // Step 1: Declare the output for the 100-input OR gate
    output out_xor      // Step 1: Declare the output for the 100-input XOR gate
);

// Step 2: AND Gate Implementation
// Perform a reduction AND operation on the input vector to produce out_and
assign out_and = &in;

// Step 3: OR Gate Implementation
// Perform a reduction OR operation on the input vector to produce out_or
assign out_or = |in;

// Step 4: XOR Gate Implementation
// Perform a reduction XOR operation on the input vector to produce out_xor
assign out_xor = ^in;

endmodule