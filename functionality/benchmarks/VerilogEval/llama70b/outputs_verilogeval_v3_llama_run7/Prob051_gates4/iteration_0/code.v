// Step 1: Declare the module and its ports
module TopModule(
    input [3:0] in,  // input port in (4 bits)
    output out_and,  // output port out_and
    output out_or,   // output port out_or
    output out_xor   // output port out_xor
);

// Step 2: Implement the 4-input AND gate
// Use the logical AND operator (&) to implement the 4-input AND gate
// The output of the AND gate should be assigned to the out_and port
// The input to the AND gate should be the 4 bits of the in port
assign out_and = in[0] & in[1] & in[2] & in[3]; // Implementation of 4-input AND gate

// Step 3: Implement the 4-input OR gate
// Use the logical OR operator (|) to implement the 4-input OR gate
// The output of the OR gate should be assigned to the out_or port
// The input to the OR gate should be the 4 bits of the in port
assign out_or = in[0] | in[1] | in[2] | in[3]; // Implementation of 4-input OR gate

// Step 4: Implement the 4-input XOR gate
// Use the logical XOR operator (^) to implement the 4-input XOR gate
// The output of the XOR gate should be assigned to the out_xor port
// The input to the XOR gate should be the 4 bits of the in port
assign out_xor = in[0] ^ in[1] ^ in[2] ^ in[3]; // Implementation of 4-input XOR gate

// Step 5: Write the Verilog code (already implemented above)

endmodule