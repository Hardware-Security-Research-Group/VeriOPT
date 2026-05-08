module TopModule(
    input [3:0] a,    // 4-bit input a
    input [3:0] b,    // 4-bit input b
    input [3:0] c,    // 4-bit input c, used to determine output
    input [3:0] d,    // 4-bit input d
    input [3:0] e,    // 4-bit input e
    output reg [3:0] q // 4-bit output q
);

    // Combinational logic to determine the value of q based on c
    always @(*) begin
        case (c) 
            4'b0000: q = b;               // If c is 0, output is b
            4'b0001: q = e;               // If c is 1, output is e
            4'b0010: q = a;               // If c is 2, output is a
            4'b0011: q = d;               // If c is 3, output is d
            default: q = 4'b1111;         // If c is 4 or greater, output is constant f (4'b1111)
        endcase
    end

endmodule