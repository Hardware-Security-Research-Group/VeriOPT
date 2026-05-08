module TopModule (
    input        sel,      // Selector input
    input  [7:0] a,        // 8-bit input 'a'
    input  [7:0] b,        // 8-bit input 'b'
    output       out       // Single bit output 'out'
);

// Fix: Adjust the logic to produce a single bit output
// Output the most significant bit (bit 7) of the selected input
assign out = sel ? b[7] : a[7];

endmodule