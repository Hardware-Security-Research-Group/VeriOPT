module gf256_mult #(
    parameter MODE = "GENERIC" // "GENERIC" (general mult) or "AES_CONST" (optimized for specific constants)
) (
    input [7:0] a,       // Byte operand in GF(2⁸)
    input [7:0] b,       // Constant multiplier in GF(2⁸) (0x01–0x0e)
    output reg [7:0] result // Result of a × b mod 0x11B in GF(2⁸)
);

    // Initialize Registers and Wires
    reg [7:0] temp_a;        // Shifting copy of a
    reg [7:0] product;       // Final product after reduction
    wire [7:0] constant;     // Holds constant multiplier

    // Parameter Setup
    assign constant = b; // Use b as the multiplier directly

    // Multiplication Logic with Fixes
    integer i; // Loop index for bit iteration
    always @(*) begin
        temp_a = a; // Initialize temp_a with input a
        product = 8'b0; // Initialize product to zero

        // Loop through each bit of b
        for (i = 0; i < 8; i = i + 1) begin
            if (constant[i]) begin
                // Fix: XOR product with temp_a when bit is set
                product = product ^ temp_a;
            end

            // Fix: Proper handling of left shift and reduction
            if (temp_a[7]) begin
                // Apply modulo operation if left shift causes overflow
                temp_a = (temp_a << 1) ^ 8'h1B;
            end else begin
                temp_a = temp_a << 1;
            end
        end

        // Fix: Assign the final product to result
        result = product;
    end

endmodule