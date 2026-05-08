// Step 1: Analyze the Karnaugh Map
// The Karnaugh map is analyzed to determine the required configuration of the multiplexers

// Step 2: Determine the Multiplexer Configuration
// Based on the Karnaugh map, the required configuration of the 4-to-1 multiplexer and the 2-to-1 multiplexers is determined
module TopModule(
  input c,
  input d,
  output [3:0] mux_in
);

// Step 3: Implement the 2-to-1 Multiplexers
// For each 2-to-1 multiplexer, the inputs and the selector input are determined
wire out1, out2, out3, out4;

// Step 3a: Implement the first 2-to-1 multiplexer for mux_in[0]
// The first 2-to-1 multiplexer is implemented with inputs 0 and 1, and selector input c
assign out1 = (c) ? 1'b1 : 1'b0;

// Step 3b: Implement the second 2-to-1 multiplexer for mux_in[1]
// The second 2-to-1 multiplexer is implemented with inputs 0 and 0, and selector input d
assign out2 = (d) ? 1'b0 : 1'b0;

// Step 3c: Implement the third 2-to-1 multiplexer for mux_in[2]
// The third 2-to-1 multiplexer is implemented with inputs 0 and 1, and selector input d
assign out3 = (d) ? 1'b1 : 1'b0;

// Step 3d: Implement the fourth 2-to-1 multiplexer for mux_in[3]
// The fourth 2-to-1 multiplexer is implemented with inputs 1 and 1, and selector input c
assign out4 = (c) ? 1'b1 : 1'b1;

// Step 4: Implement the 4-to-1 Multiplexer
// The 4-to-1 multiplexer is implemented with inputs out1, out2, out3, and out4, and selector inputs c and d
assign mux_in[0] = out1;
assign mux_in[1] = out2;
assign mux_in[2] = out3;
assign mux_in[3] = out4;

endmodule