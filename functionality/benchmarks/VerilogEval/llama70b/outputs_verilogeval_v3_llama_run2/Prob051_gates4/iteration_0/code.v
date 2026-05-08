module TopModule(
    input [3:0] in,
    output out_and,
    output out_or,
    output out_xor
);

// Step 1: Declare the module TopModule with input and output ports
// The module has been declared above with the required input and output ports

// Step 2: Implement the 4-input AND gate
// Using the bitwise AND operator (&) to implement the 4-input AND gate
assign out_and = in[3] & in[2] & in[1] & in[0]; // Implementation of 4-input AND gate

// Step 3: Implement the 4-input OR gate
// Using the bitwise OR operator (|) to implement the 4-input OR gate
assign out_or = in[3] | in[2] | in[1] | in[0]; // Implementation of 4-input OR gate

// Step 4: Implement the 4-input XOR gate
// Using the bitwise XOR operator (^) to implement the 4-input XOR gate
assign out_xor = in[3] ^ in[2] ^ in[1] ^ in[0]; // Implementation of 4-input XOR gate

// Step 5: Combine the implementations of the AND, OR, and XOR gates
// The above assign statements are used to assign the outputs of the gates to the corresponding output ports
// No additional code is required for this step as it is already handled by the assign statements

endmodule