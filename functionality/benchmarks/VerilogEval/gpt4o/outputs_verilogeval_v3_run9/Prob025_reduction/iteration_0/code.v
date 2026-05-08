module TopModule (
    input [7:0] in,     // 1b: Define the input port 'in' as an 8-bit wide input
    output parity       // 1c: Define the output port 'parity' as a 1-bit output
);

// 2a: Use the XOR operator to calculate the parity bit
// 2b: Assign the result of the XOR operation to the 'parity' output
assign parity = in[0] ^ in[1] ^ in[2] ^ in[3] ^ in[4] ^ in[5] ^ in[6] ^ in[7];

endmodule