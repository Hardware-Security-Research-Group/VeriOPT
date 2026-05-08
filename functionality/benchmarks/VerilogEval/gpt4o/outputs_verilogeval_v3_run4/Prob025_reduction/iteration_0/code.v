module TopModule(
    input [7:0] in,    // 8-bit input data
    output parity      // 1-bit output for even parity
);

// Step 2: Compute Even Parity
// We use the XOR operation on all bits of the input to compute the even parity.
// XORing all bits will result in a 1 if there's an odd number of 1s (which is even parity).
assign parity = in[0] ^ in[1] ^ in[2] ^ in[3] ^ in[4] ^ in[5] ^ in[6] ^ in[7];

endmodule