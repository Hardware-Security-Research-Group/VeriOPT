`timescale 1ns/1ns

// Step 1: Module Declaration
module gf256_mult #(
    parameter MODE = "GENERIC" // "GENERIC" or "AES_CONST"
) (
    input [7:0] a,            // 8-bit input operand
    input [7:0] b,            // 8-bit constant multiplier
    output reg [7:0] result   // 8-bit result of a × b mod 0x11B
);

    // Internal wire for intermediate results
    reg [15:0] intermediate; // 16-bit to hold multiplication result before reduction

    // Step 2: Polynomial Multiplication Logic
    always @(*) begin
        // Multiply a and b in GF(2^8)
        intermediate = a * b; // Polynomial multiplication

        // Step 3: Modular Reduction
        // Reduction modulo x^8 + x^4 + x^3 + x + 1 (0x11B)
        if (intermediate[15:8] != 0) begin
            // If degree > 8, perform reduction
            intermediate = intermediate ^ (16'h11B << (8 - 8)); // Align and XOR for reduction
        end
        if (intermediate[14:8] != 0) begin
            // Further reduction if needed
            intermediate = intermediate ^ (16'h11B << (7 - 8));
        end
        if (intermediate[13:8] != 0) begin
            // Further reduction if needed
            intermediate = intermediate ^ (16'h11B << (6 - 8));
        end
        if (intermediate[12:8] != 0) begin
            // Further reduction if needed
            intermediate = intermediate ^ (16'h11B << (5 - 8));
        end
        if (intermediate[11:8] != 0) begin
            // Further reduction if needed
            intermediate = intermediate ^ (16'h11B << (4 - 8));
        end
        if (intermediate[10:8] != 0) begin
            // Further reduction if needed
            intermediate = intermediate ^ (16'h11B << (3 - 8));
        end
        if (intermediate[9:8] != 0) begin
            // Further reduction if needed
            intermediate = intermediate ^ (16'h11B << (2 - 8));
        end

        // Step 4: Optimization for AES Constants (if MODE = "AES_CONST")
        if (MODE == "AES_CONST") begin
            // Optimize for constants like 0x02, 0x03
            case (b)
                8'h02: intermediate = {a[6:0], 1'b0} ^ (a[7] ? 8'h1B : 8'h00);
                8'h03: intermediate = a ^ ({a[6:0], 1'b0} ^ (a[7] ? 8'h1B : 8'h00));
                // Add cases for other constants if needed
                default: intermediate = a * b; // Fallback to generic multiplication
            endcase
        end

        // Step 5: Output Assignment
        result = intermediate[7:0]; // Assign result
    end

endmodule