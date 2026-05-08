// GF(2^8) Field Multiplier for AES MixColumns Operation
// Module: gf256_mult
// Implements multiplication over GF(2^8) using AES irreducible polynomial

module gf256_mult #(
    parameter MODE = "GENERIC" // "GENERIC" or "AES_CONST"
) (
    input [7:0] a,          // Operand A
    input [7:0] b,          // Constant multiplier or operand B
    output [7:0] result     // Result of a × b mod 0x11B in GF(2^8)
);

    // Intermediate wires
    reg [15:0] product;     // Intermediate product before reduction
    reg carry;              // Flag for reduction

    // Step 3: Perform Polynomial Multiplication
    always @(*) begin
        product = 0;
        // Multiply a by each bit of b
        if (b[0]) product = product ^ {8'b0, a};
        if (b[1]) product = product ^ {7'b0, a, 1'b0};
        if (b[2]) product = product ^ {6'b0, a, 2'b0};
        if (b[3]) product = product ^ {5'b0, a, 3'b0};
        if (b[4]) product = product ^ {4'b0, a, 4'b0};
        if (b[5]) product = product ^ {3'b0, a, 5'b0};
        if (b[6]) product = product ^ {2'b0, a, 6'b0};
        if (b[7]) product = product ^ {1'b0, a, 7'b0};
    end

    // Step 4: Check for Reduction and perform it
    always @(*) begin
        carry = product[15:8]; // Check if reduction is needed
        if (carry) begin
            // Reduce using the AES irreducible polynomial 0x11B
            product[7:0] = product[7:0] ^ 8'h1B;
        end
    end

    // Step 5: Mode-Specific Optimization (if applicable)
    generate
        if (MODE == "AES_CONST") begin
            // For known constants like 0x02, 0x03, etc., optimize here
            always @(*) begin
                case (b)
                    8'h02: product = {a[6:0], 1'b0} ^ (a[7] ? 8'h1B : 8'h00);
                    8'h03: product = a ^ {a[6:0], 1'b0} ^ (a[7] ? 8'h1B : 8'h00);
                    // Add more cases for other constants if needed
                    default: ; // No additional optimization
                endcase
            end
        end
    endgenerate

    // Step 6: Assign Result
    assign result = product[7:0]; // Final result after reduction

endmodule