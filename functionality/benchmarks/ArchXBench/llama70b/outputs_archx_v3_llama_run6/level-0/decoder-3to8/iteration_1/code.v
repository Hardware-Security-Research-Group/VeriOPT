// Step 1: Define the 2-to-4 Decoder Module
module decoder2to4(input [1:0] in, input enable, output [3:0] out);
  // Fix: Declare a reg to store the output value
  // This is because wire ports are not allowed to be assigned values directly
  reg [3:0] out_reg; 
  
  // Step 3: Implement the 2-to-4 Decoder Logic
  // Use the in input to select one of the four output bits
  // Use the enable signal to control the output
  always @(in or enable) begin
    if (enable) begin
      // Step 3: Implement the 2-to-4 Decoder Logic
      // Use a case statement to select the output bit based on the input
      case (in)
        2'b00: out_reg = 4'b0001; // Step 3a: Output 0001 for input 00
        2'b01: out_reg = 4'b0010; // Step 3b: Output 0010 for input 01
        2'b10: out_reg = 4'b0100; // Step 3c: Output 0100 for input 10
        2'b11: out_reg = 4'b1000; // Step 3d: Output 1000 for input 11
      endcase
    end else begin
      // Step 3e: Disable the output when the enable signal is low
      out_reg = 4'b0000;
    end
  end
  
  // Fix: Assign the output reg to the output port
  // This is because the output port is declared as a wire and cannot be assigned directly
  assign out = out_reg; // Step 3f: Assign out_reg to out
endmodule

// Step 2: Define the 3-to-8 Decoder Module
module decoder3to8(input [2:0] in, input enable, output [7:0] out);
  // Step 4: Instantiate Two 2-to-4 Decoders in the 3-to-8 Decoder Module
  wire [3:0] out1;
  wire [3:0] out2;
  
  // Step 5: Implement the MSB Selection Logic
  // Use the in[2] input to select which 2-to-4 decoder to enable
  // Step 5a: Enable the first decoder when the MSB is low
  decoder2to4 dec1(.in(in[1:0]), .enable(enable && ~in[2]), .out(out1));
  // Step 5b: Enable the second decoder when the MSB is high
  decoder2to4 dec2(.in(in[1:0]), .enable(enable && in[2]), .out(out2));
  
  // Step 6: Combine the Outputs
  // Use the output of the first 2-to-4 decoder to drive the lower four output bits (out[3:0])
  // Use the output of the second 2-to-4 decoder to drive the upper four output bits (out[7:4])
  assign out[3:0] = (in[2]) ? 4'b0000 : out1; // Step 6a: Assign out1 to out[3:0] when MSB is low
  assign out[7:4] = (in[2]) ? out2 : 4'b0000; // Step 6b: Assign out2 to out[7:4] when MSB is high
endmodule