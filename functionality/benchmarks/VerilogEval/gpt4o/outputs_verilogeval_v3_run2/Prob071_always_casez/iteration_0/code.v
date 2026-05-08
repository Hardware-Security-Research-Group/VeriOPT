module TopModule(
    input [7:0] in,    // 8-bit input vector
    output reg [2:0] pos // 3-bit output position of the first high bit
);

// Step 2: Priority Encoding Logic
// Implement the priority encoder using an always block
always @(*) begin
    // Check each bit from LSB to MSB
    casez (in)
        8'b????_???1: pos = 3'd0; // If in[0] is high
        8'b????_??10: pos = 3'd1; // If in[1] is high
        8'b????_?100: pos = 3'd2; // If in[2] is high
        8'b????_1000: pos = 3'd3; // If in[3] is high
        8'b???1_0000: pos = 3'd4; // If in[4] is high
        8'b??10_0000: pos = 3'd5; // If in[5] is high
        8'b?100_0000: pos = 3'd6; // If in[6] is high
        8'b1000_0000: pos = 3'd7; // If in[7] is high
        default: pos = 3'd0; // Default case if no bits are high
    endcase
end

endmodule