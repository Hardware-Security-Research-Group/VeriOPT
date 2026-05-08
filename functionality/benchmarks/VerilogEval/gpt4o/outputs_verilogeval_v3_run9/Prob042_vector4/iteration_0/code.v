module TopModule (
    input [7:0] in,      // Step 2: Declare the 8-bit input port
    output [31:0] out    // Step 2: Declare the 32-bit output port
);

// Step 3: Sign-Extension Logic
// Extract the most significant bit (MSB) of the input
wire sign_bit = in[7];

// Step 4: Output Assignment
// Use replication and concatenation to create the 32-bit sign-extended output
assign out = { {24{sign_bit}}, in };

endmodule