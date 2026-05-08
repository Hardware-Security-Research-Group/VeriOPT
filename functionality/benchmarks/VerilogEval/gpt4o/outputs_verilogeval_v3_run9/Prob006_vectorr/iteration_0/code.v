module TopModule(
    input [7:0] in,   // 8-bit input port
    output [7:0] out  // 8-bit output port
);

// Implementation Step 3: Bit Reversal Logic
// Reverse the bit order of the input and assign to output

assign out[0] = in[7]; // Assign the most significant bit of input to the least significant bit of output
assign out[1] = in[6]; // Assign the second most significant bit of input to the second least significant bit of output
assign out[2] = in[5]; // Continue this pattern for all bits
assign out[3] = in[4];
assign out[4] = in[3];
assign out[5] = in[2];
assign out[6] = in[1];
assign out[7] = in[0]; // Assign the least significant bit of input to the most significant bit of output

endmodule