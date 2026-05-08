module multi_8bit (
    input [7:0] A,
    input [7:0] B,
    output [15:0] product
);

    // Step 1: Module Declaration
    // The module multi_8bit has been declared with input ports A and B and output port product.

    // Step 2: Variable Declaration
    reg [7:0] multiplicand;  // Declare internal variable to store the multiplicand
    reg [7:0] multiplier;    // Declare internal variable to store the multiplier
    reg [15:0] product_reg;  // Declare internal variable to store the product

    // Step 3: Multiplication Algorithm
    always @(*) begin
        // Initialize variables
        multiplicand = A;  // Initialize multiplicand with input A
        multiplier = B;    // Initialize multiplier with input B
        product_reg = 0;   // Initialize product to 0

        // Iterate through each bit of the multiplier (B)
        for (int i = 0; i < 8; i++) begin
            // Check if the current bit of the multiplier is set (1)
            if (multiplier[i]) begin
                // Add the multiplicand to the product at the corresponding shifted position
                product_reg = product_reg + (multiplicand << i);
            end
        end

        // Step 5: Output Assignment
        // Assign the final product to the output port product
        product = product_reg;
    end

endmodule