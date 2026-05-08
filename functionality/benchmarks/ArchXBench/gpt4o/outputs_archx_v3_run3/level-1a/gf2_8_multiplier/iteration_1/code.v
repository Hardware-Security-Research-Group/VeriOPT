module gf256_mult #(
    parameter MODE = "GENERIC"  // "GENERIC" for general multiplication, "AES_CONST" for AES optimized
) (
    input [7:0] a,    // Byte operand in GF(2⁸)
    input [7:0] b,    // Constant multiplier in GF(2⁸) (0x01–0x0e)
    output [7:0] result  // Result of a × b mod 0x11B in GF(2⁸)
);

    reg [7:0] reduced;  // Final reduced product

    // Function for Polynomial multiplication and reduction
    function [7:0] gf_mult;
        input [7:0] a, b;
        integer i;
        reg [15:0] p;
        begin
            p = 0;  // Initialize product to zero
            // Step 2: Polynomial Multiplication
            for (i = 0; i < 8; i = i + 1) begin
                if (b[i]) p = p ^ (a << i);  // Accumulate shifted a if b[i] is set
            end
            // Step 3: Reduction Modulo AES Polynomial (0x11B)
            for (i = 15; i >= 8; i = i - 1) begin
                if (p[i]) p = p ^ (8'h1B << (i - 8));  // Apply reduction if high bits are set
            end
            gf_mult = p[7:0];  // Take the lower 8 bits after reduction
        end
    endfunction

    always @(*) begin
        if (MODE == "GENERIC") begin
            // Use the gf_mult function for generic multiplication
            reduced = gf_mult(a, b);
        end
        else if (MODE == "AES_CONST") begin
            // Step 4: Constant Optimization for AES_CONST Mode
            case (b)
                8'h02: reduced = (a[7] ? (a << 1) ^ 8'h1B : a << 1);  // Handle constant 0x02
                8'h03: reduced = (a[7] ? (a << 1) ^ 8'h1B : a << 1) ^ a;  // Handle constant 0x03
                // Additional cases can be added here for other AES constants
                default: reduced = gf_mult(a, b);  // Fallback to generic multiplication
            endcase
        end
    end

    // Step 5: Result Assignment
    assign result = reduced;  // Assign the reduced product to the result

endmodule