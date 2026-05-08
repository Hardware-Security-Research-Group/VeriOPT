module TopModule(
    input [3:0] in,
    output out_and,
    output out_or,
    output out_xor
);

// Step 1: Declare the module and its ports (already done above)

// Step 2: Implement the 4-input AND gate
// Use the & operator to perform a bitwise AND operation on all 4 bits of the input in
assign out_and = in[0] & in[1] & in[2] & in[3]; // Implementation of 4-input AND gate

// Step 3: Implement the 4-input OR gate
// Use the | operator to perform a bitwise OR operation on all 4 bits of the input in
assign out_or = in[0] | in[1] | in[2] | in[3]; // Implementation of 4-input OR gate

// Step 4: Implement the 4-input XOR gate
// Use the ^ operator to perform a bitwise XOR operation on all 4 bits of the input in
assign out_xor = in[0] ^ in[1] ^ in[2] ^ in[3]; // Implementation of 4-input XOR gate

// Step 5: Write the Verilog code (already done above)

endmodule