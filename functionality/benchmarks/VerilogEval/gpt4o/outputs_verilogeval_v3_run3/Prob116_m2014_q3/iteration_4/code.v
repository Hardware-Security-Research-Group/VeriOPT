module TopModule (
    input [3:0] x,       // 4-bit input x
    output reg f         // 1-bit output f
);

    // Correct implementation based on detailed truth table from Karnaugh map
    always @(*) begin
        case (x)
            4'b0010: f = 0; // Fix: x[3]x[4] = 00, x[1]x[2] = 01
            4'b0100: f = 0; // Fix: x[3]x[4] = 01, x[1]x[2] = 00
            4'b0110: f = 0; // Fix: x[3]x[4] = 01, x[1]x[2] = 10
            4'b0111: f = 1; // Fix: x[3]x[4] = 01, x[1]x[2] = 11
            4'b1000: f = 1; // Fix: x[3]x[4] = 10, x[1]x[2] = 00
            4'b1001: f = 1; // Fix: x[3]x[4] = 10, x[1]x[2] = 01
            4'b1010: f = 0; // Fix: x[3]x[4] = 10, x[1]x[2] = 10
            4'b1100: f = 1; // Fix: x[3]x[4] = 11, x[1]x[2] = 00
            4'b1101: f = 1; // Fix: x[3]x[4] = 11, x[1]x[2] = 01
            default: f = 0; // Default case for all other combinations
        endcase
    end

endmodule