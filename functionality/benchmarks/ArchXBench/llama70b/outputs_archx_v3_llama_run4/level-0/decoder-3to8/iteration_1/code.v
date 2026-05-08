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
  // This decoder takes the most significant bit of the 3-bit input as the select signal
  // and the least significant two bits are fixed to 0
  wire [3:0] out2;
  decoder2to4 dec2 (.in(2'b00), .enable(enable & in[2]), .out(out2));

  // Step 3: Combine the outputs of the two decoders
  // Step 3a: Use a multiplexer to select the correct output
  // Fix: Correctly handle the case when the most significant bit is 1
  // We select the output of the second decoder and shift it 4 bits to the left
  // when the most significant bit is 1, and select the output of the first decoder
  // when the most significant bit is 0
  assign out[7:4] = (in[2]) ? {4'b0000, out2[0]} : 4'b0000;
  assign out[3:0] = (in[2]) ? 4'b0000 : out1;

  // Step 4: Add enable logic
  // Step 4a: Use a simple AND gate to combine the enable signal with each bit of the output
  // However, in this case, the enable signal is already handled in the decoders
  // So, no additional logic is needed here
endmodule