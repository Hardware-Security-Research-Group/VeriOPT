// Step 1: Define the 2-to-4 Decoder Module
module decoder2to4(input [1:0] in, input enable, output [3:0] out);
    // Implement the 2-to-4 decoder using combinational logic
    assign out = (enable) ? (1 << in) : 4'b0;
endmodule

// Step 2: Define the 3-to-8 Decoder Module
module decoder3to8(input [2:0] in, input enable, output [7:0] out);
    // Instantiate two instances of the decoder2to4 module
    wire [3:0] dec0_out;
    wire [3:0] dec1_out;

    // Step 3: Connect the 2-to-4 Decoders
    decoder2to4 decoder2to4_0(.in(in[1:0]), .enable(enable & ~in[2]), .out(dec0_out));
    decoder2to4 decoder2to4_1(.in(in[1:0]), .enable(enable & in[2]), .out(dec1_out));

    // Step 4: Combine the Outputs
    assign out[3:0] = dec0_out;
    assign out[7:4] = dec1_out;

    // Step 5: Implement the Enable Logic (already implemented in Step 3)
endmodule