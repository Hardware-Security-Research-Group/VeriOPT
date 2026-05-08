// Step 1: Define the 2-to-4 Decoder Module
module decoder2to4(
    input [1:0] in,  // 2-bit binary input
    output [3:0] out // One-hot output
);
    // Step 3: Implement the 2-to-4 Decoder Logic
    always @(*) begin
        case (in)
            2'b00: out = 4'b0001;
            2'b01: out = 4'b0010;
            2'b10: out = 4'b0100;
            2'b11: out = 4'b1000;
            default: out = 4'b0000;
        endcase
    end
endmodule

// Step 2: Define the 3-to-8 Decoder Module
module decoder3to8(
    input [2:0] in,  // 3-bit binary input
    input enable,   // Enable signal
    output [7:0] out  // One-hot output
);
    // Step 5: Define the Enable Logic
    wire en1, en2;
    assign en1 = enable && in[2];
    assign en2 = enable && ~in[2];

    // Step 6: Instantiate the 2-to-4 Decoder Modules
    wire [3:0] out1, out2;
    decoder2to4 decoder1(.in(in[1:0]), .out(out1));
    decoder2to4 decoder2(.in(in[1:0]), .out(out2));

    // Step 4: Implement the 3-to-8 Decoder Logic
    assign out[7:4] = en1 ? out1 : 4'b0000;
    assign out[3:0] = en2 ? out2 : 4'b0000;
endmodule