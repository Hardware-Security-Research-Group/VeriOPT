module TopModule(
    input [7:0] in,   // Step 1b: Declare the input port 'in' as an 8-bit input
    output [7:0] out  // Step 1c: Declare the output port 'out' as an 8-bit output
);

// Step 2: Reverse the Bit Order
assign out[7] = in[0]; // Step 2a: Assign in[0] to out[7]
assign out[6] = in[1]; // Step 2a: Assign in[1] to out[6]
assign out[5] = in[2]; // Step 2a: Assign in[2] to out[5]
assign out[4] = in[3]; // Step 2a: Assign in[3] to out[4]
assign out[3] = in[4]; // Step 2a: Assign in[4] to out[3]
assign out[2] = in[5]; // Step 2a: Assign in[5] to out[2]
assign out[1] = in[6]; // Step 2a: Assign in[6] to out[1]
assign out[0] = in[7]; // Step 2a: Assign in[7] to out[0]

endmodule