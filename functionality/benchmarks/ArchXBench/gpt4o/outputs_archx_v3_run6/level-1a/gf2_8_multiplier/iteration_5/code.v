// Helper module for polynomial multiplication in GF(2^8)
module gf256_mult_generic (
    input [7:0] a,
    input [7:0] b,
    output reg [7:0] product
);
    integer i;
    reg [7:0] p; // Partial product
    reg [7:0] tmp; // Temporary register for shifting

    always @(*) begin
        p = 0; // Initialize partial product
        tmp = a; // Start with the multiplicand

        // Perform polynomial multiplication
        for (i = 0; i < 8; i = i + 1) begin
            if (b[i]) p = p ^ tmp; // Add to product if bit in multiplier is set
            // Shift left
            tmp = {tmp[6:0], 1'b0}; // Shift left
            // Apply reduction if overflow
            if (tmp[7]) tmp = tmp ^ 8'h1B; 
        end
        product = p; // Assign result to product
    end
endmodule

// Main module for GF(2^8) multiplication with AES reduction
module gf256_mult #(
    parameter MODE = "GENERIC"  // "GENERIC" or "AES_CONST"
) (
    input [7:0] a,       // Byte operand in GF(2^8)
    input [7:0] b,       // Constant multiplier in GF(2^8) (0x01–0x0e)
    output reg [7:0] result  // Result of a × b mod 0x11B in GF(2^8)
);

    // Step 1: Define intermediate wires
    wire [7:0] reduced_product;
    wire [7:0] mult_09, mult_0B, mult_0D, mult_0E;

    // Step 2: Instantiate the polynomial multiplication module for generic multiplication
    gf256_mult_generic mult_generic (
        .a(a),
        .b(b),
        .product(reduced_product)
    );

    // Step 4: Instantiate for AES Constants
    generate
        if (MODE == "AES_CONST") begin
            // Instantiate for each specific constant
            gf256_mult_generic mult_09_inst (.a(a), .b(8'h09), .product(mult_09));
            gf256_mult_generic mult_0B_inst (.a(a), .b(8'h0B), .product(mult_0B));
            gf256_mult_generic mult_0D_inst (.a(a), .b(8'h0D), .product(mult_0D));
            gf256_mult_generic mult_0E_inst (.a(a), .b(8'h0E), .product(mult_0E));

            always @(*) begin
                // Select result based on multiplier
                case (b)
                    8'h02: result = (a[7] ? (a << 1) ^ 8'h1B : a << 1);
                    8'h03: result = (a[7] ? ((a << 1) ^ 8'h1B) ^ a : (a << 1) ^ a);
                    8'h09: result = mult_09;
                    8'h0B: result = mult_0B;
                    8'h0D: result = mult_0D;
                    8'h0E: result = mult_0E;
                    default: result = reduced_product; // Fallback to generic logic
                endcase
            end
        end else begin
            always @(*) begin
                // Assign generic multiplication result
                result = reduced_product;
            end
        end
    endgenerate

endmodule