module TopModule (
    input [7:0] in,       // Step 2: Declare the 8-bit input port
    output [31:0] out     // Step 2: Declare the 32-bit output port
);

// Step 3: Extract the sign bit (MSB) from the input
wire sign_bit = in[7];

// Step 4 & 5: Replicate the sign bit 24 times and concatenate with input
assign out = { {24{sign_bit}}, in };

// Step 6: The concatenated result is directly assigned to the output port

endmodule