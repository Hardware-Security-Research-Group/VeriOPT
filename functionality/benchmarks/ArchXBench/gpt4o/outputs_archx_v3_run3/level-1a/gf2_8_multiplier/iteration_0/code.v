module gf256_mult #(
    parameter MODE = "GENERIC"  // "GENERIC" for general multiplication, "AES_CONST" for AES optimized
) (
    input [7:0] a,    // Byte operand in GF(2⁸)
    input [7:0] b,    // Constant multiplier in GF(2⁸) (0x01–0x0e)
    output [7:0] result  // Result of a × b mod 0x11B in GF(2⁸)
);

    // Internal wires and registers for computation
    reg [15:0] product;  // Intermediate product before reduction
    reg [7:0] reduced;   // Final reduced product

    // Step 1: Polynomial Multiplication
    integer i;
    always @(*) begin
        product = 0;  // Initialize product to zero
        for (i = 0; i < 8; i = i + 1) begin
            // If the current bit of b is set, add a shifted by i to product
            if (b[i])
                product = product ^ (a << i);
        end
    end

    // Step 2: Reduction Modulo AES Polynomial (0x11B)
    always @(*) begin
        reduced = product[7:0];  // Start with lower 8 bits of the product
        // Reduce if the 9th bit or higher is set
        if (product[8]) reduced = reduced ^ 8'h1B;
        if (product[9]) reduced = reduced ^ (8'h1B << 1);
        if (product[10]) reduced = reduced ^ (8'h1B << 2);
        if (product[11]) reduced = reduced ^ (8'h1B << 3);
        if (product[12]) reduced = reduced ^ (8'h1B << 4);
        if (product[13]) reduced = reduced ^ (8'h1B << 5);
        if (product[14]) reduced = reduced ^ (8'h1B << 6);
        if (product[15]) reduced = reduced ^ (8'h1B << 7);
    end

    // Step 3: Constant Optimization for AES_CONST Mode
    generate
        if (MODE == "AES_CONST") begin
            // Specific optimizations for constants used in AES
            always @(*) begin
                case (b)
                    8'h02: reduced = (a[7] ? (a << 1) ^ 8'h1B : a << 1);
                    8'h03: reduced = (a[7] ? (a << 1) ^ 8'h1B : a << 1) ^ a;
                    // Add similar cases for 0x09, 0x0b, 0x0d, 0x0e if needed
                    default: reduced = reduced;
                endcase
            end
        end
    endgenerate

    // Step 4: Result Assignment
    assign result = reduced;

endmodule