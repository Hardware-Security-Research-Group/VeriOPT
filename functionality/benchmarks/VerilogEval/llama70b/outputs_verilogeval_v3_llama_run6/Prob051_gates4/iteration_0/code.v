module TopModule(
    input [3:0] in,
    output out_and,
    output out_or,
    output out_xor
);

// Step 1: Declare the module
// Module name is 'TopModule' as specified in the problem statement
// Input port 'in' with a width of 4 bits
// Output ports 'out_and', 'out_or', and 'out_xor' with a width of 1 bit each

// Step 2: Implement the 4-input AND gate
// Use the bitwise AND operator (&) to implement the 4-input AND gate
// The output of the AND gate should be assigned to the 'out_and' port
assign out_and = in[0] & in[1] & in[2] & in[3];

// Step 3: Implement the 4-input OR gate
// Use the bitwise OR operator (|) to implement the 4-input OR gate
// The output of the OR gate should be assigned to the 'out_or' port
assign out_or = in[0] | in[1] | in[2] | in[3];

// Step 4: Implement the 4-input XOR gate
// Use the bitwise XOR operator (^) to implement the 4-input XOR gate
// The output of the XOR gate should be assigned to the 'out_xor' port
assign out_xor = in[0] ^ in[1] ^ in[2] ^ in[3];

// Step 5: Combine the gates
// Use assign statements to combine the implementations of the AND, OR, and XOR gates
// Ensure that the outputs of each gate are assigned to the corresponding output ports

endmodule