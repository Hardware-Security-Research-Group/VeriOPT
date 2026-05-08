module gf256_mult #(
    parameter MODE = "GENERIC" // "GENERIC" (general mult) or "AES_CONST" (optimized for specific constants)
) (
    input [7:0] a,       // Byte operand in GF(2⁸)
    input [7:0] b,       // Constant multiplier in GF(2⁸) (0x01–0x0e)
    output reg [7:0] result // Result of a × b mod 0x11B in GF(2⁸)
);

    // Step 2: Initialize Registers and Wires
    reg [15:0] intermediate; // Holds intermediate multiplication results
    reg [7:0] product;       // Final product after reduction
    reg [7:0] temp_a;        // Shifting copy of a
    wire [7:0] constant;     // Holds constant multiplier

    // Step 1: Parameter Setup
    generate
        if (MODE == "AES_CONST") begin
            // In AES_CONST mode, use a specific constant multiplier for optimization
            assign constant = b; // for AES_CONST mode, b is already the constant we need
        end else begin
            // In GENERIC mode, use b as the multiplier directly
            assign constant = b;
        end
    endgenerate

    // Step 3: Multiplication Logic
    integer i; // Loop index for bit iteration
    always @(*) begin
        temp_a = a; // Initialize temp_a with input a
        product = 8'b0; // Initialize product to zero

        // Loop through each bit of b
        for (i = 0; i < 8; i = i + 1) begin
            if (constant[i]) begin
                // If the current bit of b is 1, XOR product with temp_a
                product = product ^ temp_a;
            end

            // Left shift temp_a by 1
            temp_a = temp_a << 1;

            // If a left shift causes overflow, XOR temp_a with 0x1B for modulo operation
            if (temp_a[7]) begin
                temp_a = temp_a ^ 8'h1B;
            end
        end

        // Assign the final product to result
        result = product;
    end

endmodule