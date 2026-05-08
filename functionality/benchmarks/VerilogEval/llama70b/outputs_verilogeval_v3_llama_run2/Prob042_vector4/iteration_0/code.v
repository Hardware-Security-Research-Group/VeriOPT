module TopModule(
    input  [7:0] in,
    output [31:0] out
);

// Step 1: Extract the Sign Bit
// Extract the most significant bit (MSB) of the input 'in' and store it in a variable 'sign_bit'.
wire sign_bit = in[7];

// Step 2: Replicate the Sign Bit
// Replicate the 'sign_bit' 24 times to create a 24-bit vector 'replicated_sign_bits'.
wire [23:0] replicated_sign_bits;
assign replicated_sign_bits = {24{sign_bit}};

// Step 3: Concatenate the Replicated Sign Bits and the Input
// Concatenate the 'replicated_sign_bits' with the input 'in' to create the 32-bit output 'out'.
// Step 4: Assign the Output
// Assign the concatenated value to the output port 'out'.
assign out = {replicated_sign_bits, in};

endmodule