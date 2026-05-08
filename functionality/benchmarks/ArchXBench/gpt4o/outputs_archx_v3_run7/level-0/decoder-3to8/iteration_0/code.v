// Step 1: Define the 2-to-4 Decoder Module
module decoder2to4(
    input [1:0] in,     // 2-bit binary input
    input enable,       // Enable signal
    output reg [3:0] out // 4-bit one-hot output
);
    always @(*) begin
        if (enable) begin // Enable logic
            case (in)
                2'b00: out = 4'b0001;
                2'b01: out = 4'b0010;
                2'b10: out = 4'b0100;
                2'b11: out = 4'b1000;
                default: out = 4'b0000;
            endcase
        end else begin
            out = 4'b0000; // Disabled state, all outputs are zero
        end
    end
endmodule

// Step 2: Create the 3-to-8 Decoder Module
module decoder3to8(
    input [2:0] in,     // 3-bit binary input
    input enable,       // Enable signal
    output [7:0] out    // 8-bit one-hot output
);
    wire [3:0] out_low;  // Output of the lower 2-to-4 decoder
    wire [3:0] out_high; // Output of the higher 2-to-4 decoder

    // Step 3: Connect the 2-to-4 Decoders
    // Instantiate the first 2-to-4 decoder for lower half (0-3)
    decoder2to4 dec_low (
        .in(in[1:0]), 
        .enable(enable && !in[2]), // Enable when MSB is 0
        .out(out_low)
    );

    // Instantiate the second 2-to-4 decoder for upper half (4-7)
    decoder2to4 dec_high (
        .in(in[1:0]), 
        .enable(enable && in[2]), // Enable when MSB is 1
        .out(out_high)
    );

    // Step 4: Merge Outputs from the 2-to-4 Decoders
    assign out = {out_high, out_low};

    // Note: Enable signal is already handled within the 2-to-4 decoders
endmodule