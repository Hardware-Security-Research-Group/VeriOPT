// Step 3: Define the 2-to-4 decoder module
module decoder2to4(input [1:0] in, output reg [3:0] out); // Fix: Changed output port to reg [3:0]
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
module decoder3to8(input [2:0] in, input enable, output reg [7:0] out); // Fix: Changed output port to reg [7:0]
    // Step 4: Implement the 3-to-8 decoder using 2-to-4 decoders
    wire [3:0] decoder1_out;
    wire [3:0] decoder2_out;
    
    // Instantiate two instances of the 2-to-4 decoder module
    decoder2to4 decoder1 (.in(in[1:0]), .out(decoder1_out)); // Fix: Instantiated decoder1 with in[1:0] as input
    decoder2to4 decoder2 (.in(in[1:0]), .out(decoder2_out)); // Fix: Instantiated decoder2 with in[1:0] as input
    
    // Step 5: Add enable logic
    always @(*) begin // Fix: Used always @(*) to assign values to output port
        if (enable) begin // Fix: Added enable logic to control output
            if (in[2]) begin // Fix: Used in[2] to select which decoder output to use
                out[7:4] = decoder2_out; // Fix: Assigned decoder2 output to upper 4 bits
                out[3:0] = 4'b0000; // Fix: Cleared lower 4 bits
            end else begin
                out[7:4] = 4'b0000; // Fix: Cleared upper 4 bits
                out[3:0] = decoder1_out; // Fix: Assigned decoder1 output to lower 4 bits
            end
        end else begin // Fix: Added else clause to handle enable = 0
            out = 8'b00000000; // Fix: Cleared output when enable = 0
        end
    end
endmodule