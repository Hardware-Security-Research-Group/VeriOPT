module TopModule(
    input [3:0] in,
    output out_and,
    output out_or,
    output out_xor
);

// Step 1: Declare the module
// Module TopModule declared with input port in (4 bits) and output ports out_and, out_or, and out_xor.
// This step is already accomplished by the module declaration above.

// Step 2: Implement 4-input AND gate
// Using the logical AND operator (&) to perform a bitwise AND operation on the input bits in[3:0].
assign out_and = in[3] & in & in[1] & in[0]; // Implementing 4-input AND gate

// Step 3: Implement 4-input OR gate
// Using the logical OR operator (|) to perform a bitwise OR operation on the input bits in[3:0].
assign out_or = in[3] | in[2] | in | in[0]; // Implementing 4-input OR gate

// Step 4: Implement 4-input XOR gate
// Using the logical XOR operator (^) to perform a bitwise XOR operation on the input bits in[3:0].
assign out_xor = in[3] ^ in ^ in[1] ^ in[0]; // Implementing 4-input XOR gate

endmodule