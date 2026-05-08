module TopModule (
    input [3:0] in,  // 4-bit input
    output reg [1:0] pos  // 2-bit output to represent position
);

// Fix: Implement the priority encoder logic with complete priority handling using casez
always @(*) begin
    casez (in)
        4'b1???: pos = 2'd3;  // Fix: Handle most significant bit
        4'b01??: pos = 2'd2;  // Fix: Handle second most significant bit
        4'b001?: pos = 2'd1;  // Fix: Handle third bit
        4'b0001: pos = 2'd0;  // Fix: Handle least significant bit
        default: pos = 2'd0;  // Fix: Handle zero input case
    endcase
end

endmodule