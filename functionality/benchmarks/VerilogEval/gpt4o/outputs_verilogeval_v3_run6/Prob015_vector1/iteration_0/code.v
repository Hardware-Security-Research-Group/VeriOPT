module TopModule (
    input [15:0] in,       // 16-bit input port
    output [7:0] out_hi,   // 8-bit output port for upper byte
    output [7:0] out_lo    // 8-bit output port for lower byte
);

// Step 3: Combinational Logic
// Step 3a: Assign the lower 8 bits of `in` to `out_lo`
assign out_lo = in[7:0];

// Step 3b: Assign the upper 8 bits of `in` to `out_hi`
assign out_hi = in[15:8];

endmodule