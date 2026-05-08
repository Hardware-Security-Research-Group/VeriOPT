module TopModule (
    input [7:0] in,     // Step 1: Declare the 8-bit input port 'in'
    output parity       // Step 1: Declare the 1-bit output port 'parity'
);

// Step 2: Compute the Parity Bit
// Sub-step 2a: Calculate the even parity using XOR operation on all bits of 'in'
// Sub-step 2b: Assign the result to the output 'parity'
assign parity = in[0] ^ in[1] ^ in[2] ^ in[3] ^ in[4] ^ in[5] ^ in[6] ^ in[7];

endmodule