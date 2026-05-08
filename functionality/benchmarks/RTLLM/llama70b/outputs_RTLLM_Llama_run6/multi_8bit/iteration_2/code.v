// Step 1: Module Declaration
module multi_8bit(
    input [7:0] A, // First 8-bit input operand (representing a multiplicand)
    input [7:0] B, // Second 8-bit input operand (representing a multiplier)
    output reg [15:0] product // 16-bit output representing the product of the two 8-bit inputs (A * B)
);

// Step 2: Variable Declaration
reg [7:0] temp_A; // 8-bit variable to store the multiplicand A for shifting and adding operations
reg [7:0] i; // 8-bit counter variable to iterate through each bit of the multiplier B
reg [15:0] temp_product; // 16-bit variable to store the product (temporary variable)

// Step 3: Initialization
always @(A, B) begin // FIX: Add product to the sensitivity list, but actually, product is an output, so it should not be in the sensitivity list
    // Initialize the temporary product variable to 0
    temp_product = 0;
    // Initialize the temp_A variable to the value of A
    temp_A = A;
    
    // Step 4: Multiplication Loop
    for (i = 0; i < 8; i = i + 1) begin
        // Check if the current bit of B is 1
        if (B[i] == 1'b1) begin
            // Add the temp_A to the temporary product at the corresponding shifted position
            temp_product = temp_product + (temp_A << i);
        end
        // Shift the temp_A left by one bit to prepare for the next addition
        temp_A = temp_A << 1;
    end
    // Step 5: Output Assignment
    // Assign the final product value to the output port product
    // FIX: Use the temporary variable temp_product to store the product and then assign it to the output port product
    product = temp_product; // FIX: Changed output port product from wire to reg
end

endmodule