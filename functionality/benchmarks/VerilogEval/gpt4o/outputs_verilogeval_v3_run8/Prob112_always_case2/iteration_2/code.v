module TopModule (
    input [3:0] in,  // 4-bit input
    output reg [1:0] pos  // 2-bit output representing the position of the first '1'
);

// Implement the Priority Encoding Logic using a case statement for clarity
always @(*) begin
    case (in)
        4'b1000: pos = 2'b11; // If in[3] is '1', set pos to 3
        4'b0100: pos = 2'b10; // If in[2] is '1', set pos to 2
        4'b0010: pos = 2'b01; // If in[1] is '1', set pos to 1
        4'b0001: pos = 2'b00; // If in[0] is '1', set pos to 0
        default: pos = 2'b00; // Default case when no '1' is found
    endcase
end

endmodule