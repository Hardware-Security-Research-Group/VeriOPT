// Step 1: Define the 2-to-4 decoder module
module decoder2to4(
    input [1:0] in,  // 2-bit binary input
    input enable,    // enable signal
    output [3:0] out // one-hot output
);
    // Step 2: Implement the 2-to-4 decoder logic
    reg [3:0] out_reg;  // internal register to store the output
    always @(*) begin
        // implement the logic for the 2-to-4 decoder
        case (in)
            2'b00: out_reg = 4'b0001;
            2'b01: out_reg = 4'b0010;
            2'b10: out_reg = 4'b0100;
            2'b11: out_reg = 4'b1000;
            default: out_reg = 4'b0000;
        endcase
        // use the enable signal to control the output
        if (!enable) out_reg = 4'b0000;
    end
    // assign the internal register to the output
    assign out = out_reg;
endmodule

// Step 3: Define the 3-to-8 decoder module
module decoder3to8(
    input [2:0] in,  // 3-bit binary input
    input enable,    // enable signal
    output [7:0] out // one-hot output
);
    // Step 4: Implement the 3-to-8 decoder logic
    // use two instances of the 2-to-4 decoder module
    wire [3:0] out1, out2;  // internal wires to store the outputs of the 2-to-4 decoders
    // instantiate the 2-to-4 decoders
    decoder2to4 dec1(
        .in(in[1:0]),  // input to the first 2-to-4 decoder
        .enable(enable && in[2]),  // enable signal for the first 2-to-4 decoder
        .out(out1)  // output of the first 2-to-4 decoder
    );
    decoder2to4 dec2(
        .in(in[1:0]),  // input to the second 2-to-4 decoder
        .enable(enable && ~in[2]),  // enable signal for the second 2-to-4 decoder
        .out(out2)  // output of the second 2-to-4 decoder
    );
    // combine the outputs of the two 2-to-4 decoders
    assign out[3:0] = out2;  // assign the output of the second 2-to-4 decoder to the lower 4 bits of the output
    assign out[7:4] = out1;  // assign the output of the first 2-to-4 decoder to the upper 4 bits of the output
endmodule