module TopModule (
    input [3:0] in,    // 4-bit input
    output reg [1:0] pos // 2-bit output for position
);

// Implementation step 3: Combinational logic for priority encoding
always @(*) begin
    // Check each bit starting from the most significant bit (MSB) to the least significant bit (LSB)
    casez (in)
        4'b1???: pos = 2'd3; // If bit 3 is high, output 3
        4'b01??: pos = 2'd2; // If bit 2 is high, output 2
        4'b001?: pos = 2'd1; // If bit 1 is high, output 1
        4'b0001: pos = 2'd0; // If bit 0 is high, output 0
        default: pos = 2'd0; // If all bits are zero, output 0
    endcase
end

endmodule