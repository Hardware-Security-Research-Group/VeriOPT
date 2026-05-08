module TopModule (
    input [7:0] in,      // Step 1: Declare the input port 'in' with 8 bits
    output [31:0] out    // Step 1: Declare the output port 'out' with 32 bits
);

// Step 2: Sign-Extension Logic
// Step 2a: Extract the sign bit from the input
wire sign_bit = in[7];

// Step 2b: Replicate the sign bit 24 times
// Step 2c: Concatenate the 24 replicated sign bits with the 8-bit input
assign out = { {24{sign_bit}}, in };  // Step 3: Assign the concatenated result to the output

endmodule