module TopModule (
    input [15:0] in,       // Step 1a: Declare input port 'in' with 16 bits width
    output [7:0] out_hi,   // Step 1b: Declare output port 'out_hi' with 8 bits width
    output [7:0] out_lo    // Step 1b: Declare output port 'out_lo' with 8 bits width
);

// Step 2a: Assign the upper byte of the input to 'out_hi'
assign out_hi = in[15:8];

// Step 2b: Assign the lower byte of the input to 'out_lo'
assign out_lo = in[7:0];

endmodule