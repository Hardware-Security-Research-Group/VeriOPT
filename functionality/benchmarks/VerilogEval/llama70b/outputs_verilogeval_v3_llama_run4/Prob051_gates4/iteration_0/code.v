module TopModule(
    input [3:0] in,
    output out_and,
    output out_or,
    output out_xor
);

// Step 1: Declare the module TopModule with the given interface
// (Already declared above)

// Step 2: Implement the 4-input AND gate
// Use the logical AND operator (&) to implement the 4-input AND gate
assign out_and = in[3] & in[2] & in[1] & in[0]; // Implementation of 4-input AND gate

// Step 3: Implement the 4-input OR gate
// Use the logical OR operator (|) to implement the 4-input OR gate
assign out_or = in[3] | in[2] | in[1] | in[0]; // Implementation of 4-input OR gate

// Step 4: Implement the 4-input XOR gate
// Use the logical XOR operator (^) to implement the 4-input XOR gate
assign out_xor = in[3] ^ in[2] ^ in[1] ^ in[0]; // Implementation of 4-input XOR gate

endmodule