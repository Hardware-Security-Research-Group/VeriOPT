module gf256_mult #(
    parameter MODE = "GENERIC" // "GENERIC" (general mult) or "AES_CONST" (optimized for specific constants)
) (
    input [7:0] a,       // Byte operand in GF(2⁸)
    input [7:0] b,       // Constant multiplier in GF(2⁸) (0x01–0x0e)
    output reg [7:0] result // Result of a × b mod 0x11B in GF(2⁸)
);

    // Step 2: Initialize Registers and Wires
    reg [7:0] product;       // Final product after reduction
    reg [7:0] temp_a;        // Shifting copy of a
    wire [7:0] constant;     // Holds constant multiplier

    // Step 1: Parameter Setup
    generate
        if (MODE == "AES_CONST") begin
            // Fix: Use constant multiplier directly for AES_CONST mode
            assign constant = b; 
        end else begin
            // GENERIC mode: Use b as the multiplier directly
            assign constant = b;
        end
    endgenerate

    // Step 3: Multiplication Logic (with Fixes)
    integer i; // Loop index for bit iteration
    always @(*) begin
        temp_a = a; // Initialize temp_a with input a
        product = 8'b0; // Initialize product to zero

        // Loop through each bit of the multiplier
        for (i = 0; i < 8; i = i + 1) begin
            if (constant[i]) begin
                // Fix: Correctly XOR product with temp_a when bit is set
                product = product ^ temp_a;
            end

            // Left shift temp_a by 1
            temp_a = temp_a << 1;

            // Fix: Apply modulo operation if left shift causes overflow
            if (temp_a[7]) begin
                temp_a = temp_a ^ 8'h1B; // XOR with 0x1B for reduction
            end
        end

        // Fix: Assign the final product to result
        result = product;
    end

endmodule