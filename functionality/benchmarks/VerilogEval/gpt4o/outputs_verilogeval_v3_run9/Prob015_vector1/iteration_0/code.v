// Implementation of TopModule that splits a 16-bit input into two 8-bit outputs

module TopModule (
    input  [15:0] in,       // Step 1: Declare the 16-bit input port
    output [7:0]  out_hi,   // Step 1: Declare the 8-bit output port for the upper byte
    output [7:0]  out_lo    // Step 1: Declare the 8-bit output port for the lower byte
);

// Step 2: Assign the lower byte (bits [7:0]) of the input to out_lo
assign out_lo = in[7:0];

// Step 3: Assign the upper byte (bits [15:8]) of the input to out_hi
assign out_hi = in[15:8];

// Step 4: Ensure combinational logic with continuous assignment

endmodule