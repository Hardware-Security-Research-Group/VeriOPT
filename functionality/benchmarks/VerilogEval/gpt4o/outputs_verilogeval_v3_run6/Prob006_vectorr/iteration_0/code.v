module TopModule (
    input [7:0] in,  // 8-bit input
    output [7:0] out // 8-bit output
);

// Implementation Step 2: Bit Reversal Logic
// Reverse the bit order of 'in' and assign it to 'out'
assign out[7] = in[0]; // Most significant bit of 'out' is the least significant bit of 'in'
assign out[6] = in[1];
assign out[5] = in[2];
assign out[4] = in[3];
assign out[3] = in[4];
assign out[2] = in[5];
assign out[1] = in[6];
assign out[0] = in[7]; // Least significant bit of 'out' is the most significant bit of 'in'

endmodule