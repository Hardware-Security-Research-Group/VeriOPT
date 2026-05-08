module TopModule(
    input [3:0] in,    // 4-bit input vector
    output reg [1:0] pos // 2-bit output representing position of first '1'
);

    // Combinational Logic for Priority Encoding using a case statement
    always @(*) begin
        // Fix: Use a case statement for explicit priority encoding
        case (in)
            4'b1000: pos = 2'b11; // Highest priority for in[3]
            4'b0100: pos = 2'b10; // Next priority for in[2]
            4'b0010: pos = 2'b01; // Next priority for in[1]
            4'b0001: pos = 2'b00; // Lowest priority for in[0]
            default: pos = 2'b00; // Default case: no high bits
        endcase
    end

endmodule