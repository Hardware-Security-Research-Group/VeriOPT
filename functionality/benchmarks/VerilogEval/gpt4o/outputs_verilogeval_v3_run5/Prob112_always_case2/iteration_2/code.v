module TopModule (
    input [3:0] in,    // 4-bit input port
    output reg [1:0] pos // 2-bit output port representing the position of the first high bit
);

// Fixes: Implement a case statement for clarity and explicit handling
always @(*) begin
    // Default output is zero if no bits are high
    pos = 2'b00;

    // Use a case statement to check each input combination
    case (1'b1) // This will match the first high bit
        in[3]: pos = 2'b11; // If bit 3 is high, set output to 3
        in[2]: pos = 2'b10; // If bit 2 is high, set output to 2
        in[1]: pos = 2'b01; // If bit 1 is high, set output to 1
        in[0]: pos = 2'b00; // If bit 0 is high, set output to 0
        default: pos = 2'b00; // If none are high, output zero
    endcase
end

endmodule