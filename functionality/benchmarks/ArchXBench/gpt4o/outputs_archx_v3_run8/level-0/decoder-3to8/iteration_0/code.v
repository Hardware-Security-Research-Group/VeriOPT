// Step 1: Define the 2-to-4 Decoder Module
module decoder2to4(input [1:0] in, input enable, output [3:0] out);
    assign out = (enable) ? (1 << in) : 4'b0000;
endmodule

// Step 2: Define the Top-Level 3-to-8 Decoder Module
module decoder3to8(input [2:0] in, input enable, output [7:0] out);
    // Step 3: Instantiate the First 2-to-4 Decoder
    wire [3:0] first_stage_out;
    decoder2to4 first_decoder (
        .in(in[1:0]),
        .enable(enable),
        .out(first_stage_out)
    );

    // Step 4: Instantiate the Second and Third 2-to-4 Decoders
    wire [3:0] second_stage_out_0;
    wire [3:0] second_stage_out_1;

    // Second 2-to-4 Decoder
    decoder2to4 second_decoder_0 (
        .in(in[1:0]),
        .enable(~in[2] & enable), // Enable when MSB is 0
        .out(second_stage_out_0)
    );

    // Third 2-to-4 Decoder
    decoder2to4 second_decoder_1 (
        .in(in[1:0]),
        .enable(in[2] & enable), // Enable when MSB is 1
        .out(second_stage_out_1)
    );

    // Step 5: Connect the Outputs
    assign out[3:0] = second_stage_out_0;
    assign out[7:4] = second_stage_out_1;
endmodule