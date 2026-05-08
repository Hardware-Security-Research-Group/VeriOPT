// 2-to-4 Decoder Module
module decoder2to4(
    input [1:0] sel,        // 2-bit input
    input en,               // enable signal
    output reg [3:0] dec_out // 4 one-hot outputs
);
    // Step 1: Implement logic for 2-to-4 decoding
    always @(*) begin
        if (en) begin
            case (sel)
                2'b00: dec_out = 4'b0001;
                2'b01: dec_out = 4'b0010;
                2'b10: dec_out = 4'b0100;
                2'b11: dec_out = 4'b1000;
                default: dec_out = 4'b0000;
            endcase
        end else begin
            dec_out = 4'b0000;
        end
    end
endmodule

// 3-to-8 Decoder Module using 2-to-4 Decoders
module decoder3to8(
    input [2:0] in,         // 3-bit binary input
    input enable,           // enable signal
    output [7:0] out        // 8 one-hot outputs
);
    wire [3:0] lower_dec_out; // Output from the first 2-to-4 decoder
    wire [3:0] upper_dec_out; // Output from the second 2-to-4 decoder

    // Step 2: Instantiate the first 2-to-4 decoder for lower half
    decoder2to4 lower_decoder (
        .sel(in[1:0]),
        .en(enable && ~in[2]),
        .dec_out(lower_dec_out)
    );

    // Step 3: Instantiate the second 2-to-4 decoder for upper half
    decoder2to4 upper_decoder (
        .sel(in[1:0]),
        .en(enable && in[2]),
        .dec_out(upper_dec_out)
    );

    // Step 4: Combine outputs from both 2-to-4 decoders to form 3-to-8 output
    assign out = {upper_dec_out, lower_dec_out};
endmodule