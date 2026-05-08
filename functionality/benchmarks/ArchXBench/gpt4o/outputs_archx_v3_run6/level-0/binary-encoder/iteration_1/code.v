module binary_encoder_8to3 (
    input  [7:0] in,
    output reg [2:0] out
);

always @(*) begin
    // Fix: Handle X or Z propagation
    // If any input bit is X or Z, set output to xxx
    if (|in === 1'bx || |in === 1'bz) begin
        out = 3'bxxx;
    end else begin
        // Fix: Use a case statement for one-hot encoding logic
        // Check for valid one-hot input and assign corresponding binary index
        case (in)
            8'b00000001: out = 3'b000; // Input is one-hot at bit 0
            8'b00000010: out = 3'b001; // Input is one-hot at bit 1
            8'b00000100: out = 3'b010; // Input is one-hot at bit 2
            8'b00001000: out = 3'b011; // Input is one-hot at bit 3
            8'b00010000: out = 3'b100; // Input is one-hot at bit 4
            8'b00100000: out = 3'b101; // Input is one-hot at bit 5
            8'b01000000: out = 3'b110; // Input is one-hot at bit 6
            8'b10000000: out = 3'b111; // Input is one-hot at bit 7
            default: out = 3'b000; // Default to 0 if not valid one-hot
        endcase
    end
end

endmodule