// Helper module for polynomial multiplication in GF(2^8)
module gf256_mult_generic (
    input [7:0] a,
    input [7:0] b,
    output [15:0] product
);
    // Step 2: Polynomial Multiplication Logic
    assign product = a * b;
endmodule

// Main module for GF(2^8) multiplication with AES reduction
module gf256_mult #(
    parameter MODE = "GENERIC"  // "GENERIC" or "AES_CONST"
) (
    input [7:0] a,       // Byte operand in GF(2^8)
    input [7:0] b,       // Constant multiplier in GF(2^8) (0x01–0x0e)
    output [7:0] result  // Result of a × b mod 0x11B in GF(2^8)
);

    // Step 1: Define intermediate wires
    wire [15:0] full_product;
    wire [7:0] reduced_product;

    // Step 2: Instantiate the polynomial multiplication module
    gf256_mult_generic mult_generic (
        .a(a),
        .b(b),
        .product(full_product)
    );

    // Step 3: Corrected Modulo Reduction Logic
    reg [7:0] mod_product;
    always @(*) begin
        // Initialize mod_product with lower 8 bits of full_product
        mod_product = full_product[7:0];
        // Apply modulo reduction with 0x11B based on higher bits
        if (full_product[15]) mod_product = mod_product ^ 8'h1B; // Fix: Correct reduction application
        if (full_product[14]) mod_product = mod_product ^ (8'h1B >> 1);
        if (full_product[13]) mod_product = mod_product ^ (8'h1B >> 2);
        if (full_product[12]) mod_product = mod_product ^ (8'h1B >> 3);
        if (full_product[11]) mod_product = mod_product ^ (8'h1B >> 4);
        if (full_product[10]) mod_product = mod_product ^ (8'h1B >> 5);
        if (full_product[9])  mod_product = mod_product ^ (8'h1B >> 6);
        if (full_product[8])  mod_product = mod_product ^ (8'h1B >> 7);
    end

    // Step 4: Refactor Optimization for AES Constants
    generate
        if (MODE == "AES_CONST") begin
            // Optimized logic for constants like 0x02 and 0x03
            reg [7:0] optimized_result;
            always @(*) begin
                case (b)
                    8'h02: optimized_result = (a[7] ? (a << 1) ^ 8'h1B : a << 1);
                    8'h03: optimized_result = (a[7] ? ((a << 1) ^ 8'h1B) ^ a : (a << 1) ^ a);
                    // Add verified logic for other constants if needed
                    default: optimized_result = mod_product; // Fallback to generic logic
                endcase
            end
            assign reduced_product = optimized_result;
        end else begin
            assign reduced_product = mod_product;
        end
    endgenerate

    // Step 5: Output Assignment
    assign result = reduced_product;

endmodule