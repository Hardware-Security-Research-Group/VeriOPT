module TopModule(
    input [2:0] in,  // Step 1a: Declare the 3-bit input vector 'in'
    output reg [1:0] out  // Step 1a: Declare the 2-bit output 'out'
);

// Step 3: Count Logic
always @(*) begin
    case (in)
        3'b000: out = 2'b00; // No '1's in input
        3'b001, 3'b010, 3'b100: out = 2'b01; // One '1' in input
        3'b011, 3'b101, 3'b110: out = 2'b10; // Two '1's in input
        3'b111: out = 2'b11; // Three '1's in input
        default: out = 2'b00; // Default case, although redundant
    endcase
    // Step 4: Output Assignment done within the case statement
end

endmodule