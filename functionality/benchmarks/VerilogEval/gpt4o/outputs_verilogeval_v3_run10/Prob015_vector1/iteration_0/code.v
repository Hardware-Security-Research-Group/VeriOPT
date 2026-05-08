module TopModule (
    input [15:0] in,      // 16-bit input as specified
    output [7:0] out_hi,  // 8-bit output for the upper byte
    output [7:0] out_lo   // 8-bit output for the lower byte
);

// Step 3: Combinational Logic
// Assign the upper 8 bits of the input to out_hi
assign out_hi = in[15:8];

// Assign the lower 8 bits of the input to out_lo
assign out_lo = in[7:0];

endmodule