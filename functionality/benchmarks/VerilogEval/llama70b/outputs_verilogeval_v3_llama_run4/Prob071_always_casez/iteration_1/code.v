// Define the module TopModule with the correct input and output ports
// Fix: Explicitly declare pos as an output reg
module TopModule(
    input [7:0] in,
    output reg [2:0] pos
);

// Define the priority encoder logic
// Fix: Use a case statement or bitwise operations for better readability and efficiency
// Here, we're using a case statement with casez to handle the priority encoder logic
always @(*) begin
    // Check each bit in the input vector from least significant to most significant
    // and report the position of the first bit that is 1
    casez (in)
        8'b00000001: pos = 3'd0; // If the least significant bit is 1, report its position (0)
        8'b00000010: pos = 3'd1; // If the second least significant bit is 1, report its position (1)
        8'b00000100: pos = 3'd2; // If the third least significant bit is 1, report its position (2)
        8'b00001000: pos = 3'd3; // If the fourth least significant bit is 1, report its position (3)
        8'b00010000: pos = 3'd4; // If the fifth least significant bit is 1, report its position (4)
        8'b00100000: pos = 3'd5; // If the sixth least significant bit is 1, report its position (5)
        8'b01000000: pos = 3'd6; // If the seventh least significant bit is 1, report its position (6)
        8'b10000000: pos = 3'd7; // If the most significant bit is 1, report its position (7)
        default: pos = 3'd0; // If no bits are 1, report zero
    endcase
end

endmodule