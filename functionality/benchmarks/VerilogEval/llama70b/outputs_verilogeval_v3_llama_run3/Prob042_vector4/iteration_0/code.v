module TopModule(
    input [7:0] in,  // input port 'in' as an 8-bit signal
    output [31:0] out // output port 'out' as a 32-bit signal
);

// Step 1: Define the module and its ports (already done above)

// Step 2: Determine the sign bit of the input
wire sign_bit = in[7];  // Identify the most significant bit (MSB) of the input 'in'

// Step 3: Replicate the sign bit
wire [23:0] replicated_sign_bit;  // Declare a 24-bit signal to hold the replicated sign bit
assign replicated_sign_bit = {24{sign_bit}};  // Replicate the sign bit 24 times

// Step 4: Concatenate the replicated sign bit with the input
assign out = {replicated_sign_bit, in};  // Concatenate the 24-bit replicated sign bit signal with the 8-bit input 'in'

// Step 5: Assign the output signal (already done above)

endmodule