module TopModule (
    input [3:0] in,    // 4-bit input port
    output reg [1:0] pos // 2-bit output port representing the position of the first high bit
);

// Fixes: Revert to a sequential if-else structure for correct priority encoding
always @(*) begin
    // Default output is zero if no bits are high
    pos = 2'b00;

    // Check each bit starting from the highest priority (bit 3) down to bit 0
    if (in[3])
        pos = 2'b11; // If bit 3 is high, set output to 3
    else if (in[2])
        pos = 2'b10; // If bit 2 is high, set output to 2
    else if (in[1])
        pos = 2'b01; // If bit 1 is high, set output to 1
    else if (in[0])
        pos = 2'b00; // If bit 0 is high, set output to 0
    // If none of the above, pos remains 0 (from default case)
end

endmodule