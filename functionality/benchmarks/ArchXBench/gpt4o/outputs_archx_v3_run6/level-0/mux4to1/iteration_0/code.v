// Define the 2-to-1 Multiplexer Module
module mux2to1 (
    input  a,       // First input bit
    input  b,       // Second input bit
    input  sel,     // Select signal
    output y        // Output of the multiplexer
);
    // Implementation: Choose 'a' if sel is 0, otherwise choose 'b'
    assign y = (sel) ? b : a;
endmodule

// Define the 4-to-1 Multiplexer Using 2-to-1 Multiplexers
module mux_4to1 (
    input  [3:0] in,    // 4-bit input bus
    input  [1:0] sel,   // 2-bit select signal
    output       out    // 1-bit output
);
    wire y0, y1;  // Intermediate wires for first-level outputs

    // First level of 2-to-1 multiplexers
    mux2to1 u0 (
        .a(in[0]),      // Connect in[0] to input 'a' of mux2to1
        .b(in[1]),      // Connect in[1] to input 'b' of mux2to1
        .sel(sel[0]),   // Use sel[0] for selection
        .y(y0)          // Output to intermediate wire y0
    );

    mux2to1 u1 (
        .a(in[2]),      // Connect in[2] to input 'a' of mux2to1
        .b(in[3]),      // Connect in[3] to input 'b' of mux2to1
        .sel(sel[0]),   // Use sel[0] for selection
        .y(y1)          // Output to intermediate wire y1
    );

    // Second level of 2-to-1 multiplexer
    mux2to1 u2 (
        .a(y0),         // Connect y0 to input 'a' of mux2to1
        .b(y1),         // Connect y1 to input 'b' of mux2to1
        .sel(sel[1]),   // Use sel[1] for final selection
        .y(out)         // Output to final output wire out
    );

endmodule