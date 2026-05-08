// Step 1: Module Declaration
module TopModule (
    // Step 1a: Define the input and output ports
    input [15:0] in,     // Step 2a: Declare a 16-bit input port named 'in'
    output [7:0] out_hi, // Step 2b: Declare an 8-bit output port named 'out_hi'
    output [7:0] out_lo  // Step 2c: Declare an 8-bit output port named 'out_lo'
);

// Step 3: Implement Combinational Logic
// Step 3a: Assign the upper byte of the input to 'out_hi'
assign out_hi = in[15:8];

// Step 3b: Assign the lower byte of the input to 'out_lo'
assign out_lo = in[7:0];

// Step 4: End the Module
endmodule // End of TopModule