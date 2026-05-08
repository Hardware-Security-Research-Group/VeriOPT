module TopModule(
    input [3:0] in,
    output reg [1:0] pos
);

// Step 1: Declare the module (already done above)

// Step 2: Priority Encoder Logic
// Check each bit of the input vector from most significant bit (MSB) to least significant bit (LSB)
// If a 1 bit is found, output its position (0-indexed)
always @(*) begin
    // Step 3: Handle the case where no input bits are high
    // If none of the input bits are high (i.e., input is zero), output zero
    // Fix: Use a case statement to check each input bit
    case (in)
        // Fix: Output position 3 when MSB is 1
        4'b1000: pos = 2'b11;
        // Fix: Output position 2 when second bit is 1
        4'b0100: pos = 2'b10;
        // Fix: Output position 1 when third bit is 1
        4'b0010: pos = 2'b01;
        // Fix: Output position 0 when LSB is 1
        4'b0001: pos = 2'b00;
        // Fix: Output 0 when no input bits are high
        default: pos = 2'b00;
    endcase
end

// Step 4: Assign output based on the position of the first 1 bit found
// This is already handled in the case statement above

// Step 5: Use Verilog syntax (already done above)

endmodule