// Step 1: Define the 2-to-4 Decoder Module
module decoder2to4(
    input [1:0] in,      // 2-bit input
    input enable,        // Enable signal
    output reg [3:0] out // 4-bit one-hot output
);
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
            out = 4'b0000; // Disable output if not enabled
        end
    end
endmodule

// Step 3: Implement the Main 3-to-8 Decoder
module decoder3to8(
    input [2:0] in,      // 3-bit binary input
    input enable,        // Enable signal
    output [7:0] out     // 8-bit one-hot output
);
    // Intermediate wires to connect outputs of 2-to-4 decoders
    wire [3:0] lower_half, upper_half;

    // Step 4: Logic for 3-to-8 Decoder using 2-to-4 Decoders
    // Instantiate the first 2-to-4 decoder for lower half when MSB is 0
    decoder2to4 lower_decoder (
        .in(in[1:0]), 
        .enable(enable & ~in[2]), // Enable when MSB is 0
        .out(lower_half)
    );

    // Instantiate the second 2-to-4 decoder for upper half when MSB is 1
    decoder2to4 upper_decoder (
        .in(in[1:0]), 
        .enable(enable & in[2]), // Enable when MSB is 1
        .out(upper_half)
    );

    // Step 5: Wire the Outputs
    // Combine the outputs of the two decoders
    assign out = {upper_half, lower_half};

endmodule