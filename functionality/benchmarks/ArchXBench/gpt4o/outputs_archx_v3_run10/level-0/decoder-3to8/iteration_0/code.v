// 2-to-4 Decoder Module
module decoder2to4 (
    input [1:0] in,      // 2-bit binary input
    input enable,        // Enable signal for the decoder
    output reg [3:0] out // One-hot output
);
    // Combinational logic for 2-to-4 decoder
    always @(*) begin
        if (enable) begin
            case (in)
                2'b00: out = 4'b0001;
                2'b01: out = 4'b0010;
                2'b10: out = 4'b0100;
                2'b11: out = 4'b1000;
                default: out = 4'b0000;
            endcase
        end else begin
            out = 4'b0000; // Output zero if not enabled
        end
    end
endmodule

// 3-to-8 Decoder Module using 2-to-4 Decoders
module decoder3to8 (
    input [2:0] in,     // 3-bit binary input
    input enable,       // Enable signal for the decoder
    output [7:0] out    // One-hot output
);
    // Internal wires to connect the two 2-to-4 decoders
    wire [3:0] lower_dec_out;
    wire [3:0] upper_dec_out;

    // Instantiate the first 2-to-4 Decoder
    // Handles the lower half of the output (out[3:0])
    decoder2to4 lower_decoder (
        .in(in[1:0]),                     // Use the least significant bits of input
        .enable(enable && ~in[2]),        // Enable when in[2] is 0
        .out(lower_dec_out)               // Connect to lower half of output
    );

    // Instantiate the second 2-to-4 Decoder
    // Handles the upper half of the output (out[7:4])
    decoder2to4 upper_decoder (
        .in(in[1:0]),                     // Use the least significant bits of input
        .enable(enable && in[2]),         // Enable when in[2] is 1
        .out(upper_dec_out)               // Connect to upper half of output
    );

    // Combining outputs from both decoders to form the final 8-bit output
    assign out = {upper_dec_out, lower_dec_out};

endmodule