// GF(2^8) Field Multiplier for AES MixColumns Operation
// Module: gf256_mult
// Implements multiplication over GF(2^8) using AES irreducible polynomial

module gf256_mult #(
    parameter MODE = "GENERIC" // "GENERIC" or "AES_CONST"
) (
    input [7:0] a,          // Operand A
    input [7:0] b,          // Constant multiplier or operand B
    output reg [7:0] result // Result of a × b mod 0x11B in GF(2^8)
);

    // Intermediate wires and variables
    reg [15:0] product;     // Intermediate product before reduction
    reg [7:0] tmp;          // Temporary storage for computation
    integer i;              // Loop variable

    always @(*) begin
        // Initialize the product to zero
        product = 0;
        tmp = a;

        // Step 3: Perform Polynomial Multiplication
        for (i = 0; i < 8; i = i + 1) begin
            // Multiply a by each bit of b
            if (b[i]) product = product ^ (tmp << i);

            // Implement reduction logic on temporary variable
            if (tmp[7]) 
                tmp = (tmp << 1) ^ 8'h1B; // Reduce using the AES irreducible polynomial
            else 
                tmp = tmp << 1;
        end

        // Step 4: Reduction Logic
        if (product[15:8] != 0) begin
            product = product ^ (8'h1B << 8); // Apply reduction if necessary
        end

        // Step 5: Mode-Specific Optimization for AES Constants
        if (MODE == "AES_CONST") begin
            case (b)
                // Optimized handling for AES constants
                8'h02: result = (a << 1) ^ (a[7] ? 8'h1B : 8'h00);
                8'h03: result = a ^ ((a << 1) ^ (a[7] ? 8'h1B : 8'h00));
                8'h09: result = a ^ ((a << 3) ^ (a[7] ? 8'h1B : 8'h00) ^ (a[6] ? 8'h1B : 8'h00) ^ (a[5] ? 8'h1B : 8'h00));
                8'h0B: result = a ^ ((a << 1) ^ (a[7] ? 8'h1B : 8'h00)) ^ ((a << 3) ^ (a[7] ? 8'h1B : 8'h00) ^ (a[6] ? 8'h1B : 8'h00) ^ (a[5] ? 8'h1B : 8'h00));
                8'h0D: result = a ^ ((a << 2) ^ (a[7] ? 8'h1B : 8'h00) ^ (a[6] ? 8'h1B : 8'h00)) ^ ((a << 3) ^ (a[7] ? 8'h1B : 8'h00) ^ (a[6] ? 8'h1B : 8'h00) ^ (a[5] ? 8'h1B : 8'h00));
                8'h0E: result = ((a << 1) ^ (a[7] ? 8'h1B : 8'h00)) ^ ((a << 2) ^ (a[7] ? 8'h1B : 8'h00) ^ (a[6] ? 8'h1B : 8'h00)) ^ ((a << 3) ^ (a[7] ? 8'h1B : 8'h00) ^ (a[6] ? 8'h1B : 8'h00) ^ (a[5] ? 8'h1B : 8'h00));
                default: result = product[7:0]; // Default case
            endcase
        end else begin
            result = product[7:0]; // Generic mode result
        end
    end

endmodule