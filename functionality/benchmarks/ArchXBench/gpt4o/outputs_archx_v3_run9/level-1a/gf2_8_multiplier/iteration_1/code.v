`timescale 1ns/1ns

// Helper Module for Polynomial Multiplication in GF(2^8)
module gf256_polynomial_mult(
    input [7:0] a,
    input [7:0] b,
    output [15:0] product
);
    // Step 3: Perform polynomial multiplication
    assign product = (b[0] ? a : 0) ^
                     (b[1] ? (a << 1) : 0) ^
                     (b[2] ? (a << 2) : 0) ^
                     (b[3] ? (a << 3) : 0) ^
                     (b[4] ? (a << 4) : 0) ^
                     (b[5] ? (a << 5) : 0) ^
                     (b[6] ? (a << 6) : 0) ^
                     (b[7] ? (a << 7) : 0);
endmodule

// Main Module for GF(2^8) Multiplier with AES Reduction
module gf256_mult #(
    parameter MODE = "GENERIC" // Step 2: Mode selection parameter
) (
    input [7:0] a,
    input [7:0] b,
    output reg [7:0] result // Fix: Changed result from wire to reg
);

    wire [15:0] intermediate; // Intermediate product before reduction
    reg [15:0] reduced; // Register for reduced product
    wire [8:0] mod_polynomial = 9'h11B; // AES irreducible polynomial

    // Instantiate the helper module for polynomial multiplication
    gf256_polynomial_mult poly_mult (
        .a(a),
        .b(b),
        .product(intermediate)
    );

    // Step 4: Modular reduction
    always @(*) begin
        reduced = intermediate;
        // Shift and reduce
        for (integer i = 15; i >= 8; i = i - 1) begin
            if (reduced[i]) begin
                reduced = reduced ^ (mod_polynomial << (i - 8));
            end
        end
    end

    // Step 5: Constant Multiplier Optimization (especially for AES_CONST mode)
    generate
        if (MODE == "AES_CONST") begin
            // Implement specific optimizations for constants
            always @(*) begin
                case (b)
                    8'h02: result = (a << 1) ^ (a[7] ? 8'h1B : 0);
                    8'h03: result = ((a << 1) ^ a) ^ (a[7] ? 8'h1B : 0);
                    default: result = reduced[7:0];
                endcase
            end
        end else begin
            always @(*) begin
                result = reduced[7:0]; // Fix: Ensure result is assigned in an always block
            end
        end
    endgenerate

endmodule