module TopModule (
    input [7:0] in,    // Step 1b: Define the 8-bit input port
    output [7:0] out   // Step 1b: Define the 8-bit output port
);

// Step 2: Bit Reversal Logic
// Using continuous assignment to reverse the bits from input to output
assign out[7] = in[0]; // Step 2b: Assigning in[0] to out[7]
assign out[6] = in[1]; // Step 2b: Assigning in[1] to out[6]
assign out[5] = in[2]; // Step 2b: Assigning in[2] to out[5]
assign out[4] = in[3]; // Step 2b: Assigning in[3] to out[4]
assign out[3] = in[4]; // Step 2b: Assigning in[4] to out[3]
assign out[2] = in[5]; // Step 2b: Assigning in[5] to out[2]
assign out[1] = in[6]; // Step 2b: Assigning in[6] to out[1]
assign out[0] = in[7]; // Step 2b: Assigning in[7] to out[0]

endmodule