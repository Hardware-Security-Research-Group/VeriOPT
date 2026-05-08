// Step 1: Define the 2-to-4 Decoder Module
module decoder2to4 (
    input [1:0] in,    // 2-bit input
    input enable,      // Enable signal
    output [3:0] out   // 4-bit one-hot output
);
    // Implementing 2-to-4 decoder logic using structural gates
    assign out[0] = enable & ~in[1] & ~in[0];
    assign out[1] = enable & ~in[1] & in[0];
    assign out[2] = enable & in[1] & ~in[0];
    assign out[3] = enable & in[1] & in[0];
endmodule

// Step 2: Define the 3-to-8 Decoder Module
module decoder3to8 (
    input [2:0] in,    // 3-bit input
    input enable,      // Enable signal
    output [7:0] out   // 8-bit one-hot output
);
    // Step 3: Split Input for MSB Control
    wire enable0 = enable & ~in[2]; // Enable signal for first 2-to-4 decoder
    wire enable1 = enable & in[2];  // Enable signal for second 2-to-4 decoder

    // Step 4: Instantiate Two 2-to-4 Decoders
    decoder2to4 lower_decoder (
        .in(in[1:0]),    // Pass lower 2 bits of input
        .enable(enable0), // Enable based on MSB
        .out(out[3:0])   // Connect to lower 4 bits of output
    );

    decoder2to4 upper_decoder (
        .in(in[1:0]),    // Pass lower 2 bits of input
        .enable(enable1), // Enable based on MSB
        .out(out[7:4])   // Connect to upper 4 bits of output
    );

    // Step 5: Combine Outputs
    // Outputs are already combined by connecting the 2-to-4 decoder outputs to the 3-to-8 decoder's outputs

endmodule