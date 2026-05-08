// Helper module for polynomial multiplication in GF(2^8)
module gf256_mult_generic (
    input [7:0] a,
    input [7:0] b,
    output reg [7:0] product
);
    integer i;
    reg [15:0] tmp;
    always @(*) begin
        tmp = 0;
        for (i = 0; i < 8; i = i + 1) begin
            if (b[i]) tmp = tmp ^ (a << i);
        end
        product = tmp[7:0];
        // Fix: Correct Modulo Reduction with 0x11B
        if (tmp[15]) product = product ^ 8'h1B;
        if (tmp[14]) product = product ^ (8'h1B >> 1);
        if (tmp[13]) product = product ^ (8'h1B >> 2);
        if (tmp[12]) product = product ^ (8'h1B >> 3);
        if (tmp[11]) product = product ^ (8'h1B >> 4);
        if (tmp[10]) product = product ^ (8'h1B >> 5);
        if (tmp[9])  product = product ^ (8'h1B >> 6);
        if (tmp[8])  product = product ^ (8'h1B >> 7);
    end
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
    wire [7:0] reduced_product;

    // Step 2: Instantiate the polynomial multiplication module
    gf256_mult_generic mult_generic (
        .a(a),
        .b(b),
        .product(reduced_product)
    );

    // Step 4: Refactor Optimization for AES Constants
    generate
        if (MODE == "AES_CONST") begin
            // Fix: Optimized logic for constants like 0x02, 0x03, 0x09, 0x0B, 0x0D, 0x0E
            reg [7:0] optimized_result;
            always @(*) begin
                case (b)
                    8'h02: optimized_result = (a[7] ? (a << 1) ^ 8'h1B : a << 1);
                    8'h03: optimized_result = (a[7] ? ((a << 1) ^ 8'h1B) ^ a : (a << 1) ^ a);
                    8'h09: optimized_result = gf256_mult_generic(a, 8'h09);
                    8'h0B: optimized_result = gf256_mult_generic(a, 8'h0B);
                    8'h0D: optimized_result = gf256_mult_generic(a, 8'h0D);
                    8'h0E: optimized_result = gf256_mult_generic(a, 8'h0E);
                    default: optimized_result = reduced_product; // Fallback to generic logic
                endcase
            end
            assign result = optimized_result;
        end else begin
            assign result = reduced_product;
        end
    endgenerate

endmodule