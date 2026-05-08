module TopModule (
    input [7:0] in,   // 8-bit input vector
    output reg [2:0] pos  // 3-bit output indicating position of first high bit
);

// Step 2: Priority Encoding Logic
always @(*) begin
    // Step 3: Handling the Case of No High Bits
    pos = 3'd0;  // Default to zero if no bits are high

    // Fix: Use if-else structure to prioritize least significant bit
    // Check each bit from least significant to most significant
    if (in[0]) pos = 3'd0;  // If in[0] is high, set pos to 0
    else if (in[1]) pos = 3'd1;  // If in[1] is high, set pos to 1
    else if (in[2]) pos = 3'd2;  // If in[2] is high, set pos to 2
    else if (in[3]) pos = 3'd3;  // If in[3] is high, set pos to 3
    else if (in[4]) pos = 3'd4;  // If in[4] is high, set pos to 4
    else if (in[5]) pos = 3'd5;  // If in[5] is high, set pos to 5
    else if (in[6]) pos = 3'd6;  // If in[6] is high, set pos to 6
    else if (in[7]) pos = 3'd7;  // If in[7] is high, set pos to 7
end

endmodule