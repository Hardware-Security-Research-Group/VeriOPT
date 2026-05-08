module TopModule (
    input [255:0] in,  // Step 2: Declare the 256-bit input vector
    input [7:0] sel,   // Step 2: Declare the 8-bit selection input
    output out         // Step 2: Declare the 1-bit output
);

// Step 3: Implement Multiplexer Logic
// Use the 8-bit 'sel' to select one of the 256 bits from 'in'
// Assign the selected bit to 'out'
assign out = in[sel];

endmodule