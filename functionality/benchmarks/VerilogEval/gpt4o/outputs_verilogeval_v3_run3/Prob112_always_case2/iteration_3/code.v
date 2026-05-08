module TopModule (
    input [3:0] in,  // 4-bit input
    output reg [1:0] pos  // 2-bit output representing position
);

// Combinational Logic for Priority Encoding
always @(*) begin
    // Fix: Use casez for handling priority with multiple bits set
    casez (in)
        4'b1???: pos = 2'b11;  // Bit 3 is set, highest priority
        4'b01??: pos = 2'b10;  // Bit 2 is set, next priority
        4'b001?: pos = 2'b01;  // Bit 1 is set
        4'b0001: pos = 2'b00;  // Bit 0 is set
        default: pos = 2'b00;  // All bits are zero
    endcase
end

endmodule