module TopModule(
    input [3:0] a,
    input [3:0] b,
    input [3:0] c,
    input [3:0] d,
    input [3:0] e,
    output reg [3:0] q
);

    // Implement combinational logic using a case statement
    always @(*) begin
        case (c)
            4'b0000: q = b;      // When c is 0, output q is b
            4'b0001: q = e;      // When c is 1, output q is e
            4'b0010: q = a;      // When c is 2, output q is a
            4'b0011: q = d;      // When c is 3, output q is d
            default: q = 4'b1111; // For c >= 4, output q is f (4'b1111)
        endcase
    end

endmodule