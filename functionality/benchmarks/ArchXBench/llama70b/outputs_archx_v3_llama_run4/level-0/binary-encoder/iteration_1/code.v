// Define the module and ports
module binary_encoder_8to3 (
    input  [7:0] in,  // One-hot 8-bit input
    output [2:0] out  // 3-bit binary output
);

    reg [2:0] output_value;  // Declare a reg to store the output value

    // Always block to determine the output value
    always @(*) begin
        // Check if the input is unknown
        if ($isunknown(in)) begin
            // Fix: Set output to unknown if input is unknown
            output_value = 3'bx;  // If input is unknown, set output to unknown
        end else if (|in != 1'b1) begin
            // Fix: Set output to 000 if no input bits are set or more than one input bit is set
            output_value = 3'b000;  // If no input bits are set or more than one input bit is set, set output to 000
        end else if (in == 8'bxxxxxxx1) begin
            // Fix: Set output to xxx if the input is xxxxxx1
            output_value = 3'bx;  // If the input is xxxxxx1, set output to xxx
        end else if (in[0] === 1'bx) begin
            // Fix: Set output to xxx if the least significant bit is x
            output_value = 3'bx;  // If the least significant bit is x, set output to xxx
        end else begin
            // Use a case statement to determine the output value
            case (in)
                8'b00000001: output_value = 3'b000;  // If in[0] is high, output is 000
                8'b00000010: output_value = 3'b001;  // If in[1] is high, output is 001
                8'b00000100: output_value = 3'b010;  // If in[2] is high, output is 010
                8'b00001000: output_value = 3'b011;  // If in[3] is high, output is 011
                8'b00010000: output_value = 3'b100;  // If in[4] is high, output is 100
                8'b00100000: output_value = 3'b101;  // If in[5] is high, output is 101
                8'b01000000: output_value = 3'b110;  // If in[6] is high, output is 110
                8'b10000000: output_value = 3'b111;  // If in[7] is high, output is 111
            endcase
        end

        // Assign the output value to the output port
        out = output_value;  // Assign the output
    end

endmodule