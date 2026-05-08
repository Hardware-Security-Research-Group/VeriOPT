module TopModule (
    input [7:0] in,  // 8-bit input signal
    output parity    // 1-bit output for even parity
);

// Step 2: Calculate Parity
// XOR all bits of the input to get the even parity bit
assign parity = in[0] ^ in[1] ^ in[2] ^ in[3] ^ in[4] ^ in[5] ^ in[6] ^ in[7];

// Step 3: Output the Parity
// The calculated parity is directly assigned to the output

endmodule