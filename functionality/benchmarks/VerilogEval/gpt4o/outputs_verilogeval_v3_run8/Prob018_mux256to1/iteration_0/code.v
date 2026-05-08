module TopModule (
    input [255:0] in,  // 256-bit input vector
    input [7:0] sel,   // 8-bit selector
    output out         // 1-bit output
);

// Step 2 & 3: Implement the multiplexer logic
// Use the sel input to index into the in vector
// Assign the selected bit to the output
assign out = in[sel];

endmodule