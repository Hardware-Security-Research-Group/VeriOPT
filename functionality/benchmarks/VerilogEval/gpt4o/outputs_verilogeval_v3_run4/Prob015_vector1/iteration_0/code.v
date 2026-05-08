module TopModule (
    input [15:0] in,     // Step 2: Define the 16-bit input port
    output [7:0] out_hi, // Step 2: Define the 8-bit output port for the upper byte
    output [7:0] out_lo  // Step 2: Define the 8-bit output port for the lower byte
);

// Step 3: Implement the logic for splitting
assign out_hi = in[15:8]; // Step 3a: Assign the upper byte of the input to out_hi
assign out_lo = in[7:0];  // Step 3b: Assign the lower byte of the input to out_lo

endmodule // Step 4: End the module