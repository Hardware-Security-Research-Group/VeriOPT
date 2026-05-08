// Step 1: Define the module interface
module TopModule(
    input [3:0] in,
    output out_and,
    output out_or,
    output out_xor
);

// Step 2: Implement the 4-input AND gate
// This step uses the logical AND operator (&) to compute the output of the 4-input AND gate.
assign out_and = in[3] & in[2] & in[1] & in[0];

// Step 3: Implement the 4-input OR gate
// This step uses the logical OR operator (|) to compute the output of the 4-input OR gate.
assign out_or = in[3] | in[2] | in[1] | in[0];

// Step 4: Implement the 4-input XOR gate
// This step uses the logical XOR operator (^) to compute the output of the 4-input XOR gate.
assign out_xor = in[3] ^ in[2] ^ in[1] ^ in[0];

endmodule