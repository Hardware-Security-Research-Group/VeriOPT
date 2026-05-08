module multi_8bit(
    input [7:0] A,
    input [7:0] B,
    output reg [15:0] product
);

// Step 1: Module Declaration
// The module multi_8bit is declared with input ports A and B, and output port product.

// Step 2: Variable Declaration
// Variables are declared to store the intermediate results.
reg [15:0] temp_product; // Temporary product variable
reg [7:0] shifted_A; // Shifted multiplicand variable

// Step 3: Initialization
// The product is initialized to 0.
initial begin
    product = 16'd0; // Initialize product to 0
end

// Step 4: Multiplication Loop
// A loop is implemented to iterate through each bit of the multiplier B.
always @(A or B) begin
    temp_product = 16'd0; // Reset temp_product
    shifted_A = A; // Initialize shifted_A with A
    for (int i = 0; i < 8; i = i + 1) begin
        // Step 5: Bit Checking
        // Each bit of the multiplier B is checked to determine if it is set (1) or not.
        if (B[i] == 1'b1) begin
            // Step 6: Addition
            // If the bit is set, add the multiplicand A to the product at the corresponding shifted position.
            temp_product = temp_product + (shifted_A << i);
        end
        // Step 7: Shifting
        // The multiplicand A is shifted left by one bit to prepare for the next addition.
        shifted_A = shifted_A << 1;
    end
    // Step 8: Loop Termination
    // The loop terminates when all bits of the multiplier B have been processed.
    // Step 9: Output Assignment
    // The final product is assigned to the output port product.
    product = temp_product;
end

endmodule