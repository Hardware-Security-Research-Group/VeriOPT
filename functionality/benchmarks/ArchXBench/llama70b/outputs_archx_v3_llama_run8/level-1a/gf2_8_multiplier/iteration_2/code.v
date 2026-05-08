// Step 1: Define the Irreducible Polynomial and Field Parameters
// Define the irreducible polynomial m(x) = x^8 + x^4 + x^3 + x + 1 (0x11B)
`define IRREDUCIBLE_POLY 8'h11B

// Define the field size (2^8) and the modulus (0x11B)
`define FIELD_SIZE 256
`define MODULUS `IRREDUCIBLE_POLY

// Step 2: Choose a Multiplication Algorithm
// Select the "bit-parallel" method for multiplication
module gf256_mult #(
    parameter MODE = "GENERIC"
) (
    input [7:0] a,
    input [7:0] b,
    // Fix: Declare result as reg instead of wire to allow assignment
    output reg [7:0] result // Changed from wire to reg
);

    // Step 3: Implement the Multiplication Logic
    // Use a bitwise approach to perform the modular polynomial multiplication
    reg [7:0] p, tmp;
    always @(*) begin
        // Initialize the product to 0
        p = 8'd0;
        
        // Initialize the temporary variable to the multiplicand (a)
        tmp = a;
        
        // Perform the multiplication
        for (int i = 0; i < 8; i = i + 1) begin
            // Check if the current bit of the multiplier (b) is 1
            if (b[i]) begin
                // Add the temporary variable to the product
                p = p ^ tmp;
            end
            
            // Update the temporary variable for the next iteration
            // Fix: Use the correct formula to update the temporary variable
            tmp = {tmp[6:0],1'b0} ^ (8'h1B & {8{tmp[7]}}); // Changed to use the correct formula
        end
        
        // Assign the product to the result
        result = p;
    end

endmodule