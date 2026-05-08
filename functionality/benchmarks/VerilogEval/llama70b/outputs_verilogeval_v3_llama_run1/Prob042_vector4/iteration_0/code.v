module TopModule(
    input [7:0] in, 
    output [31:0] out
);

// Step 1: Declare the module and its ports (already done above)

// Step 2: Identify the sign bit
wire sign_bit = in[7]; // Identify the sign bit of the input

// Step 3: Replicate the sign bit
wire [23:0] replicated_sign_bits; // Create a 24-bit vector to store the replicated sign bits
assign replicated_sign_bits = {24{sign_bit}}; // Replicate the sign bit 24 times

// Step 4: Concatenate the replicated sign bits with the input
assign out = {replicated_sign_bits, in}; // Concatenate the 24-bit vector of replicated sign bits with the 8-bit input

// Step 5: Assign the output (already done above)

endmodule