// Step 1: Module Declaration
// Declare the module named 'TopModule' with specified input and output ports
module TopModule (
    input [3:0] in,       // 4-bit input vector
    output out_and,       // 1-bit output for AND gate
    output out_or,        // 1-bit output for OR gate
    output out_xor        // 1-bit output for XOR gate
);

// Step 2: AND Gate Implementation
// Compute the logical AND of all bits in the input vector 'in'
// Assign the result to the output 'out_and'
assign out_and = in[3] & in[2] & in[1] & in[0];

// Step 3: OR Gate Implementation
// Compute the logical OR of all bits in the input vector 'in'
// Assign the result to the output 'out_or'
assign out_or = in[3] | in[2] | in[1] | in[0];

// Step 4: XOR Gate Implementation
// Compute the logical XOR of all bits in the input vector 'in'
// Assign the result to the output 'out_xor'
assign out_xor = in[3] ^ in[2] ^ in[1] ^ in[0];

endmodule