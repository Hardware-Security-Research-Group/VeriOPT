// Step 1: Define the 2-to-4 Decoder Module
module decoder2to4(input [1:0] in, input enable, output [3:0] out);
    // Implementation of the 2-to-4 decoder logic
    assign out = (enable) ? (1 << in) : 4'b0000;
endmodule

// Step 2: Implement the 3-to-8 Decoder Using 2-to-4 Decoders
module decoder3to8(input [2:0] in, input enable, output [7:0] out);
    // Step 2.1: MSB Selection
    wire enable_first_decoder = enable & ~in[2]; // Enable when MSB is 0
    wire enable_second_decoder = enable & in[2]; // Enable when MSB is 1

    // Step 2.2: Instantiation of 2-to-4 Decoders
    wire [3:0] out_first_decoder;
    wire [3:0] out_second_decoder;

    decoder2to4 first_decoder (
        .in(in[1:0]),
        .enable(enable_first_decoder),
        .out(out_first_decoder)
    );

    decoder2to4 second_decoder (
        .in(in[1:0]),
        .enable(enable_second_decoder),
        .out(out_second_decoder)
    );

    // Step 2.3: Connection Logic
    assign out[3:0] = out_first_decoder;  // Connect output of the first decoder
    assign out[7:4] = out_second_decoder; // Connect output of the second decoder

    // Step 2.4: Top-Level Logic
    // The enable signal is already considered in the sub-module logic
endmodule