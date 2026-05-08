module TopModule(
    input [7:0] in,      // 8-bit input
    output parity        // Output parity bit
);

// Step 2: Internal Logic for Parity Calculation
// Calculate the even parity by XORing all bits of the input
assign parity = in[0] ^ in[1] ^ in[2] ^ in[3] ^ in[4] ^ in[5] ^ in[6] ^ in[7];

// Step 4: End Module
endmodule