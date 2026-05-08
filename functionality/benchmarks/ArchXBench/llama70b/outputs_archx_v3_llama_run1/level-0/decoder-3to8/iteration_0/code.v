// Step 3: Define the 2-to-4 decoder module
module decoder2to4(input [1:0] in, output [3:0] out);
    // Implementation of the 2-to-4 decoder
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

// Step 6: Define the module signature for the 3-to-8 decoder
module decoder3to8(input [2:0] in, input enable, output [7:0] out);
    // Step 4: Implement the 3-to-8 decoder using 2-to-4 decoders
    wire [3:0] decoder1_out;
    wire [3:0] decoder2_out;
    
    // Instantiate two instances of the 2-to-4 decoder module
    decoder2to4 decoder1 (.in(in[1:0]), .out(decoder1_out));
    decoder2to4 decoder2 (.in(in[1:0]), .out(decoder2_out));
    
    // Step 5: Add enable logic
    wire [7:0] temp_out;
    assign temp_out[3:0] = in[2] ? decoder2_out : decoder1_out;
    assign temp_out[7:4] = 4'b0000;
    
    // Step 5 (continued): Add enable logic to enable or disable the output
    assign out = enable ? temp_out : 8'b00000000;
endmodule