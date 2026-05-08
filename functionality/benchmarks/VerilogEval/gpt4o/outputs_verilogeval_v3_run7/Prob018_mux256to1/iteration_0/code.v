module TopModule (
    input  [255:0] in,  // 256-bit input vector
    input  [7:0]   sel, // 8-bit selection input
    output         out  // 1-bit output
);

    // Step 2 & 3: Implement the multiplexer logic using an assign statement.
    // The 'sel' input is used to index into the 'in' vector, selecting the appropriate bit.
    // The selected bit is directly connected to the output 'out'.
    assign out = in[sel];

endmodule