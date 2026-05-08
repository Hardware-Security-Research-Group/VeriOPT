// Step 1: Define the Module Interface
module TopModule(
    input [7:0] in,  // 8-bit input
    output [31:0] out // 32-bit output
);

// Step 2: Identify the Sign Bit
// The sign bit is the most significant bit (MSB) of the input, which is in[7]

// Step 3: Replicate the Sign Bit
// Replicate the sign bit 24 times
// This can be done using Verilog's replication operator

// Step 4 & 5: Concatenate the Replicated Sign Bit Vector with the Input
// Step 6: Assign the Output
// Assign the result of the sign extension operation to the output port 'out'
assign out = {24{in[7]}, in}; // Replicate the sign bit 24 times and concatenate with the input

endmodule