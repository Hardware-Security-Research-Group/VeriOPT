module TopModule (
    input [3:0] a,   // 4-bit input 'a'
    input [3:0] b,   // 4-bit input 'b'
    input [3:0] c,   // 4-bit input 'c'
    input [3:0] d,   // 4-bit input 'd'
    input [3:0] e,   // 4-bit input 'e'
    output reg [3:0] q  // 4-bit output 'q'
);

    // Implement combinational logic to determine output 'q'
    always @(*) begin
        case (c)
            4'b0000: q = b;      // When 'c' is 0, assign 'q' with the value of 'b'
            4'b0001: q = e;      // When 'c' is 1, assign 'q' with the value of 'e'
            4'b0010: q = a;      // When 'c' is 2, assign 'q' with the value of 'a'
            4'b0011: q = d;      // When 'c' is 3, assign 'q' with the value of 'd'
            default: q = 4'b1111; // For 'c' values 4 to f, assign 'q' with 'f' (4'b1111)
        endcase
    end

endmodule