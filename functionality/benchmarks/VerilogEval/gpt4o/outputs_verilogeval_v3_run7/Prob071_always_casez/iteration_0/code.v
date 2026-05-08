module TopModule(
    input [7:0] in,     // 8-bit input
    output reg [2:0] pos // 3-bit output for position
);

// Implementation Step 1: Module Declaration
// Step 1a: Declare the module TopModule with input and output ports

// Implementation Step 2: Combinational Logic Design
always @(*) begin
    // Step 2a: Implement a priority encoder using combinational logic
    // Step 2b: Use if-else statements to determine the position of the first high bit

    // Default output if no bits are high
    pos = 3'd0;

    // Step 3: Priority Encoding Logic
    // Step 3a: Check each bit from LSB to MSB
    if (in[0]) begin
        pos = 3'd0; // Bit 0 is high
    end else if (in[1]) begin
        pos = 3'd1; // Bit 1 is high
    end else if (in[2]) begin
        pos = 3'd2; // Bit 2 is high
    end else if (in[3]) begin
        pos = 3'd3; // Bit 3 is high
    end else if (in[4]) begin
        pos = 3'd4; // Bit 4 is high
    end else if (in[5]) begin
        pos = 3'd5; // Bit 5 is high
    end else if (in[6]) begin
        pos = 3'd6; // Bit 6 is high
    end else if (in[7]) begin
        pos = 3'd7; // Bit 7 is high
    end
    // Step 3b: If a bit is high, set pos to the current bit index
    // Step 3c: If no bits are high, pos remains zero (default)
end

endmodule