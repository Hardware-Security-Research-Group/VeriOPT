module TopModule(
    input [3:0] a, // 4-bit input a
    input [3:0] b, // 4-bit input b
    input [3:0] c, // 4-bit input c
    input [3:0] d, // 4-bit input d
    input [3:0] e, // 4-bit input e
    output reg [3:0] q // 4-bit output q
);

// Implementation Step 2 and 3: Combinational Logic Implementation
// Determine output based on the value of c using a combinational logic block
always @(*) begin
    case (c)
        4'd0: q = b;        // If c == 0, q is assigned the value of b
        4'd1: q = e;        // If c == 1, q is assigned the value of e
        4'd2: q = a;        // If c == 2, q is assigned the value of a
        4'd3: q = d;        // If c == 3, q is assigned the value of d
        default: q = 4'b1111; // If c >= 4, q is assigned the value 4'b1111
    endcase
end

endmodule