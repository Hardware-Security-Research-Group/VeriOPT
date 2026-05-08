module TopModule (
    input [3:0] in,  // 4-bit input
    output reg [1:0] pos  // 2-bit output for position
);

// Step 2: Implement the Priority Encoder Logic
always @(*) begin
    // Check each bit starting from the highest order
    case (1'b1)  // Use a case statement to find the first high bit
        in[3]: pos = 2'b11;  // If in[3] is high, pos = 3
        in[2]: pos = 2'b10;  // If in[2] is high, pos = 2
        in[1]: pos = 2'b01;  // If in[1] is high, pos = 1
        in[0]: pos = 2'b00;  // If in[0] is high, pos = 0
        default: pos = 2'b00;  // If none are high, pos = 0
    endcase
end

endmodule