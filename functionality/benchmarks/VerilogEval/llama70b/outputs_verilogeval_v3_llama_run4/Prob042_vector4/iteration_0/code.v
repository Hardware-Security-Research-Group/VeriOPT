module TopModule(
    input [7:0] in,  // input port in (8 bits)
    output [31:0] out // output port out (32 bits)
);

// Step 1: Declare the module TopModule with the specified interface
// (already done in the module declaration above)

// Step 2: Determine the sign bit of the input number
// Identify the most significant bit (MSB) of the input number in (bit 7)
wire sign_bit = in[7]; // store the MSB in a variable

// Step 3: Replicate the sign bit 24 times
// Use a concatenation operator to replicate the sign bit 24 times
wire [23:0] replicated_sign_bits = {24{sign_bit}}; // replicate the sign bit 24 times

// Step 4: Concatenate the replicated sign bits with the original input number
// Use a concatenation operator to combine the replicated sign bits with the original 8-bit input number
assign out = {replicated_sign_bits, in}; // concatenate the replicated sign bits with the input number

// Step 5: Implement the logic in a Verilog module
// (already done in the code above)

endmodule