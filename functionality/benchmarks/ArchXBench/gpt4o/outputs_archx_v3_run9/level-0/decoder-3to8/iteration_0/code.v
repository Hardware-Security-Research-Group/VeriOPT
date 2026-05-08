`timescale 1ns/1ns

// Step 2: Submodule - 2-to-4 Decoder
// This module takes a 2-bit input and an enable signal and produces a 4-bit one-hot output.
module decoder2to4(input [1:0] a, input en, output reg [3:0] y);
    always @(*) begin
        if (en) begin
            case (a)
                2'b00: y = 4'b0001;
                2'b01: y = 4'b0010;
                2'b10: y = 4'b0100;
                2'b11: y = 4'b1000;
                default: y = 4'b0000;
            endcase
        end else begin
            y = 4'b0000; // Disable output if en is low
        end
    end
endmodule

// Step 1: Declare the Main Module
// Top-level module for 3-to-8 decoder
module decoder3to8(input [2:0] in, input enable, output [7:0] out);

    // Step 3: Instantiate 2-to-4 Decoders
    wire [3:0] low_out, high_out;

    decoder2to4 decoder_low(
        .a(in[1:0]),  // Connect the lower 2 bits of `in` to both decoders
        .en(enable & ~in[2]),  // Enable low decoder when MSB in[2] is 0
        .y(low_out)
    );

    decoder2to4 decoder_high(
        .a(in[1:0]),  // Connect the lower 2 bits of `in` to both decoders
        .en(enable & in[2]),  // Enable high decoder when MSB in[2] is 1
        .y(high_out)
    );

    // Step 5: Connect the Inputs and Outputs
    assign out[3:0] = low_out & {4{~in[2]}};  // Activate low outputs only when in[2] is 0
    assign out[7:4] = high_out & {4{in[2]}};  // Activate high outputs only when in[2] is 1

    // Step 6: Enable Logic is inherently managed by the enable signals in the decoder instances

endmodule