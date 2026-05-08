// Step 1: Define the 2-to-4 decoder module
module decoder2to4(input [1:0] in, input enable, output [3:0] out);
    // Step 2: Implement the 2-to-4 decoder logic
    assign out[0] = (enable && in == 2'b00) ? 1'b1 : 1'b0; // Step 2a: Implement the decoder logic for output 0
    assign out[1] = (enable && in == 2'b01) ? 1'b1 : 1'b0; // Step 2b: Implement the decoder logic for output 1
    assign out[2] = (enable && in == 2'b10) ? 1'b1 : 1'b0; // Step 2c: Implement the decoder logic for output 2
    assign out[3] = (enable && in == 2'b11) ? 1'b1 : 1'b0; // Step 2d: Implement the decoder logic for output 3
endmodule

// Step 3: Define the 3-to-8 decoder module
module decoder3to8(input [2:0] in, input enable, output [7:0] out);
    // Step 4: Instantiate two 2-to-4 decoders
    wire [3:0] dec1_out; // Step 4a: Declare the output of the first 2-to-4 decoder
    wire [3:0] dec2_out; // Step 4b: Declare the output of the second 2-to-4 decoder
    decoder2to4 dec1(.in(in[1:0]), .enable(enable), .out(dec1_out)); // Step 4c: Instantiate the first 2-to-4 decoder
    decoder2to4 dec2(.in(in[1:0]), .enable(enable), .out(dec2_out)); // Step 4d: Instantiate the second 2-to-4 decoder

    // Step 5: Implement the MSB selection logic
    assign out = (in[2] == 1'b0) ? {4'b0000, dec1_out} : {dec2_out, 4'b0000}; // Step 5a: Select the output based on the MSB
endmodule