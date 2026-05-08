module TopModule (
    input [3:0] in,  // 4-bit input
    output reg [1:0] pos  // 2-bit output to represent position
);

// Fix: Simplify logic using a case statement for clarity
always @(*) begin
    case (in)
        4'b1000: pos = 2'd3;  // Most significant bit
        4'b0100: pos = 2'd2;  // Second most significant bit
        4'b0010: pos = 2'd1;  // Third bit
        4'b0001: pos = 2'd0;  // Least significant bit
        default: pos = 2'd0;  // Default case for zero input
    endcase
end

endmodule