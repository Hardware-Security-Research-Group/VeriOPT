module TopModule(
    input [7:0] in,  // Step 1: Define the input port in as an 8-bit signal
    output [31:0] out // Step 1: Define the output port out as a 32-bit signal
);

// Step 2: Determine the sign bit
wire sign_bit = in[7];  // Identify the most significant bit (MSB) of the input signal in

// Step 3: Replicate the sign bit
wire [23:0] replicated_sign_bit = {24{sign_bit}};  // Replicate the sign bit 24 times

// Step 4: Concatenate the replicated sign bit with the input signal
wire [31:0] concatenated_signal = {replicated_sign_bit, in};  // Concatenate the 24-bit replicated sign bit with the 8-bit input signal in

// Step 5: Assign the output signal
assign out = concatenated_signal;  // Assign the concatenated signal to the output port out

endmodule