module binary_encoder_8to3 (
    input  [7:0] in,
    output reg [2:0] out
);

// Fix Implementation: Logic Implementation with X Propagation
always @* begin
    // Fix: Check for X states in the input and propagate X to the output
    if (in[7] === 1'bx || in[6] === 1'bx || in[5] === 1'bx || in[4] === 1'bx ||
        in[3] === 1'bx || in[2] === 1'bx || in[1] === 1'bx || in[0] === 1'bx) begin
        out = 3'bxxx; // Propagate X if any input is X
    end else begin
        // Original Implementation: Use a case statement to determine the output
        case (in)
            8'b00000001: out = 3'b000; // Input bit 0 is high
            8'b00000010: out = 3'b001; // Input bit 1 is high
            8'b00000100: out = 3'b010; // Input bit 2 is high
            8'b00001000: out = 3'b011; // Input bit 3 is high
            8'b00010000: out = 3'b100; // Input bit 4 is high
            8'b00100000: out = 3'b101; // Input bit 5 is high
            8'b01000000: out = 3'b110; // Input bit 6 is high
            8'b10000000: out = 3'b111; // Input bit 7 is high
            // Default case: If no valid one-hot input, set output to 0
            default: out = 3'b000;
        endcase
    end
end

endmodule