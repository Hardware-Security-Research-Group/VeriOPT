module TopModule (
    input [3:0] in,  // 4-bit input
    output reg [1:0] pos  // 2-bit output representing position
);

// Step 2: Combinational Logic for Priority Encoding
always @(*) begin
    // Step 4: Default Condition - If no bits are set, output is zero
    pos = 2'b00;  // Default output

    // Step 3: Logic Implementation using case statement for clarity
    // Fix: Use casez to handle priority logic with don't-care conditions
    casez (in)
        4'b1???: pos = 2'b11;  // Bit 3 is set
        4'b01??: pos = 2'b10;  // Bit 2 is set
        4'b001?: pos = 2'b01;  // Bit 1 is set
        4'b0001: pos = 2'b00;  // Bit 0 is set
        default: pos = 2'b00;  // All bits are zero (handled by default)
    endcase
end

endmodule