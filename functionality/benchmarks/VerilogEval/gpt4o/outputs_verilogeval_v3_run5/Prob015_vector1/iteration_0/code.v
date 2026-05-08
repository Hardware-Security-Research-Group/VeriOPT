module TopModule (
    input [15:0] in,       // Step 1: Declare the module with a 16-bit input port
    output [7:0] out_hi,   // Step 1: Declare an 8-bit output port for the upper byte
    output [7:0] out_lo    // Step 1: Declare an 8-bit output port for the lower byte
);

// Step 2: Implement the combinational logic
// Step 3: Assign Outputs
assign out_lo = in[7:0];   // Assign the lower byte of 'in' to 'out_lo'
assign out_hi = in[15:8];  // Assign the upper byte of 'in' to 'out_hi'

endmodule