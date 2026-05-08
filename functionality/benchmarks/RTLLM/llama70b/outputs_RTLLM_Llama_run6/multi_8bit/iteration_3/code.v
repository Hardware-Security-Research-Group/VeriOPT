// Step 1: Module Declaration
module multi_8bit(
    input [7:0] A, // First 8-bit input operand (representing a multiplicand)
    input [7:0] B, // Second 8-bit input operand (representing a multiplier)
    output reg [15:0] product // 16-bit output representing the product of the two 8-bit inputs (A * B)
);

// Step 2: Variable Declaration
reg [15:0] temp_product; // 16-bit variable to store the product (temporary variable)

// Step 3: Initialization
always @(A or B) begin
    // Initialize the temporary product variable to 0
    temp_product = 0;
    // Step 4: Multiplication Loop
    // FIX: Use a for loop to iterate through each bit of the multiplier B
    for (int i = 0; i < 8; i = i + 1) begin
        // Check if the current bit of B is 1
        if (B[i] == 1'b1) begin
            // FIX: Add the A shifted by the position of the bit to the temporary product
            // This is the correct way to perform the multiplication operation
            temp_product = temp_product + (A << i);
        end
    end
    // Step 5: Output Assignment
    // Assign the final product value to the output port product
    product = temp_product; // FIX: Assign the final product value to the output port product
end

endmodule