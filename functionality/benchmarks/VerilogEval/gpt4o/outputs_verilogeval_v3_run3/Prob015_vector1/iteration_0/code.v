module TopModule (
    input [15:0] in,        // Step 2: Define the input port 'in' as a 16-bit wide signal
    output [7:0] out_hi,    // Step 2: Define the output port 'out_hi' as an 8-bit wide signal
    output [7:0] out_lo     // Step 2: Define the output port 'out_lo' as an 8-bit wide signal
);

// Step 3: Implement the combinational logic to split the input signal
assign out_hi = in[15:8];   // Assign the upper 8 bits of 'in' to 'out_hi'
assign out_lo = in[7:0];    // Assign the lower 8 bits of 'in' to 'out_lo'

endmodule // Step 4: End of the module