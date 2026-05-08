module TopModule(
    input  [7:0] in,  // input 8-bit number
    output [31:0] out  // output 32-bit sign-extended number
);

// Step 1: Define the module interface
// Module TopModule is defined with input port 'in' as 8 bits and output port 'out' as 32 bits

// Step 2: Extract the sign bit
// Identify the most significant bit (bit 7) of the input number 'in'
wire sign_bit = in[7];

// Step 3: Replicate the sign bit
// Create a 24-bit sequence by replicating the sign bit 24 times
wire [23:0] replicated_sign_bits;
assign replicated_sign_bits = {24{sign_bit}};

// Step 4: Concatenate the replicated sign bits with the input number
// Concatenate the 24-bit sequence of the sign bit with the 8-bit input number 'in'
assign out = {replicated_sign_bits, in};

// Step 5: Assign the result to the output port
// The resulting 32-bit sign-extended number is assigned to the output port 'out'
// This is already done in Step 4

endmodule