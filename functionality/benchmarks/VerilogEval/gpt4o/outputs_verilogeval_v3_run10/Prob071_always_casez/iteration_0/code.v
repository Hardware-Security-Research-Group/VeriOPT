module TopModule (
    input [7:0] in,   // 8-bit input vector
    output reg [2:0] pos  // 3-bit output indicating position of first high bit
);

// Step 2: Priority Encoding Logic
always @(*) begin
    // Step 3: Handling the Case of No High Bits
    pos = 3'd0;  // Default to zero if no bits are high

    // Step 2: Check each bit from least significant to most significant
    casex (in)
        8'b00000001: pos = 3'd0;  // If in[0] is high
        8'b0000001x: pos = 3'd1;  // If in[1] is high and in[0] is low
        8'b000001xx: pos = 3'd2;  // If in[2] is high and previous are low
        8'b00001xxx: pos = 3'd3;  // If in[3] is high and previous are low
        8'b0001xxxx: pos = 3'd4;  // If in[4] is high and previous are low
        8'b001xxxxx: pos = 3'd5;  // If in[5] is high and previous are low
        8'b01xxxxxx: pos = 3'd6;  // If in[6] is high and previous are low
        8'b1xxxxxxx: pos = 3'd7;  // If in[7] is high and previous are low
        default: pos = 3'd0;      // Default case, no bits high
    endcase
end

endmodule