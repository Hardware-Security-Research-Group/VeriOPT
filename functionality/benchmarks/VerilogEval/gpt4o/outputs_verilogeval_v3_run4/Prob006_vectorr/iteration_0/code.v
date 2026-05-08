module TopModule (
    input [7:0] in,   // 8-bit input port
    output [7:0] out  // 8-bit output port
);

// Step 2: Bit Reversal Logic
// Implement the logic to reverse the bits of the 8-bit input signal 'in'
assign out[0] = in[7]; // Reverse bit 7 to bit 0
assign out[1] = in[6]; // Reverse bit 6 to bit 1
assign out[2] = in[5]; // Reverse bit 5 to bit 2
assign out[3] = in[4]; // Reverse bit 4 to bit 3
assign out[4] = in[3]; // Reverse bit 3 to bit 4
assign out[5] = in[2]; // Reverse bit 2 to bit 5
assign out[6] = in[1]; // Reverse bit 1 to bit 6
assign out[7] = in[0]; // Reverse bit 0 to bit 7

// Step 3: Output Assignment
// The assignments above automatically assign the reversed sequence to the output port 'out'

endmodule