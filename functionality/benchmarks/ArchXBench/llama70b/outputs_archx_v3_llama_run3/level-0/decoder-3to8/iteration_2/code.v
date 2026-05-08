// Step 2: 2-to-4 Decoder Module
module decoder2to4(input [1:0] in, output reg [3:0] out);
    // Implement 2-to-4 decoder logic
    always @(in) begin
        case (in)
            2'b00: out = 4'b0001;
            2'b01: out = 4'b0010;
            2'b10: out = 4'b0100;
            2'b11: out = 4'b1000;
            default: out = 4'b0000;
        endcase
    end
endmodule

// Step 1: Module Declaration
module decoder3to8(input [2:0] in, input enable, output [7:0] out);
    // Step 3: Hierarchical Structure
    wire [3:0] out1;
    wire [3:0] out2;

    // Step 3: Instantiate two 2-to-4 decoders
    decoder2to4 decoder1(.in(in[1:0]),.out(out1)); // Explicitly show the connection of inputs and outputs
    decoder2to4 decoder2(.in(in[1:0]),.out(out2)); // Explicitly show the connection of inputs and outputs

    // Step 4: Enable Logic
    // Assign the output based on the enable signal and the input
    // Fix: Correctly implement the 3-to-8 decoder logic by selecting the output of the two 2-to-4 decoders
    assign out[7:4] = enable? (in[2]? out2 : 4'b0000) : 4'b0000; // Fix: Select the output of the second decoder if in[2] is 1
    assign out[3:0] = enable? (in[2]? 4'b0000 : out1) : 4'b0000; // Fix: Select the output of the first decoder if in[2] is 0
endmodule