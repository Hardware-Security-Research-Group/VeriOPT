module TopModule(
    input [3:0] a,  // 4-bit input a
    input [3:0] b,  // 4-bit input b
    input [3:0] c,  // 4-bit input c
    input [3:0] d,  // 4-bit input d
    input [3:0] e,  // 4-bit input e
    output reg [3:0] q // 4-bit output q
);

// Step 3: Implement Combinational Logic
always @(*) begin
    case (c)
        4'b0000: q = b;        // c = 0, q = b
        4'b0001: q = e;        // c = 1, q = e
        4'b0010: q = a;        // c = 2, q = a
        4'b0011: q = d;        // c = 3, q = d
        default: q = 4'b1111;  // c = 4 to 15, q = f (4'b1111)
    endcase
end

endmodule