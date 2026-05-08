// Step 1: Define the 2-to-4 decoder module
module decoder2to4(input [1:0] in, input enable, output [3:0] out);
  // Implement the 2-to-4 decoder logic
  // Step 1a: Use bitwise operations to determine the output
  assign out = (enable) ? (1 << in) : 4'b0;
endmodule

// Step 2: Instantiate two 2-to-4 decoders
module decoder3to8(input [2:0] in, input enable, output [7:0] out);
  // Step 2a: Instantiate the first 2-to-4 decoder
  // This decoder takes the least significant two bits of the 3-bit input
  wire [3:0] out1;
  decoder2to4 dec1 (.in(in[1:0]), .enable(enable), .out(out1));

  // Step 2b: Instantiate the second 2-to-4 decoder
  // Fix: Use the same input value for both decoders
  wire [3:0] out2;
  decoder2to4 dec2 (.in(in[1:0]), .enable(enable & in[2]), .out(out2));

  // Step 3: Combine the outputs of the two decoders
  // Step 3a: Use a multiplexer to select the correct output
  // Fix: Shift the output of the second decoder to the correct position
  assign out = (in[2]) ? {out2, 4'b0000} : {4'b0000, out1};
  // Fix: This line combines the output of the two decoders and assigns it to the output
endmodule