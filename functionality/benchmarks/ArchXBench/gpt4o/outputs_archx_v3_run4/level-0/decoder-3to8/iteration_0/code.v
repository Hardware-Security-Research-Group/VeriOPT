// 2-to-4 Decoder Module Definition
module decoder2to4(
    input [1:0] in,       // 2-bit binary input
    input enable,         // Enable signal
    output reg [3:0] out  // 4-bit one-hot output
);
    // Implement the 2-to-4 decoder logic
    always @(*) begin
        if (enable) begin
            // Decode the input to a one-hot output when enabled
            case (in)
                2'b00: out = 4'b0001;
                2'b01: out = 4'b0010;
                2'b10: out = 4'b0100;
                2'b11: out = 4'b1000;
                default: out = 4'b0000;
            endcase
        end else begin
            // Output is zero when not enabled
            out = 4'b0000;
        end
    end
endmodule

// 3-to-8 Decoder Module Definition
module decoder3to8(
    input [2:0] in,       // 3-bit binary input
    input enable,         // Enable signal
    output [7:0] out      // 8-bit one-hot output
);

    // Internal signals for connecting 2-to-4 decoders
    wire [3:0] lower_out;
    wire [3:0] upper_out;

    // Instantiate the first 2-to-4 decoder for lower outputs (out[3:0])
    decoder2to4 lower_decoder (
        .in(in[1:0]),          // Connect the 2 LSBs of the input
        .enable(enable & ~in[2]), // Enable when global enable is high and MSB is 0
        .out(lower_out)        // Connect to lower half of the output
    );

    // Instantiate the second 2-to-4 decoder for upper outputs (out[7:4])
    decoder2to4 upper_decoder (
        .in(in[1:0]),          // Connect the 2 LSBs of the input
        .enable(enable & in[2]), // Enable when global enable is high and MSB is 1
        .out(upper_out)        // Connect to upper half of the output
    );

    // Combine the outputs from the two 2-to-4 decoders
    assign out = {upper_out, lower_out};

endmodule