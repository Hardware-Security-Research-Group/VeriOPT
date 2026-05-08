module TopModule (
    input [7:0] in,      // Step 1: Declare 8-bit input port
    output [31:0] out    // Step 1: Declare 32-bit output port
);

// Step 2: Sign-Extension Logic
// Extract the most significant bit (MSB) from input 'in'
wire sign_bit = in[7];

// Step 3: Concatenate Bits
// - Replicate the sign bit 24 times
// - Concatenate the replicated bits with the original 8-bit input
assign out = { {24{sign_bit}}, in }; // Step 3: Output Assignment

endmodule