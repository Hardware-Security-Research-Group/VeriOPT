// Step 1: Declare the module and its ports
module multi_8bit (
    input [7:0] A, // First 8-bit input operand (representing a multiplicand)
    input [7:0] B, // Second 8-bit input operand (representing a multiplier)
    output reg [15:0] product // 16-bit output representing the product of the two 8-bit inputs (A * B)
);

    // Step 2: Initialize the product register
    reg [15:0] temp_product; // Declare a 16-bit register to store the product
    reg [7:0] temp_A; // Declare a register to store the multiplicand (A)

    // Step 3: Iterate through each bit of the multiplier (B)
    // Step 4: Shift the multiplicand (A) left by one bit
    // Step 5: Continue the process until all bits of the multiplier have been processed
    // Step 6: Assign the final product to the output port
    // Step 7: Implement the logic for adding the multiplicand to the product
    always @(A or B) begin
        // Initialize the product register to zero
        temp_product = 0;
        temp_A = A; // Initialize the multiplicand (A)
        for (int i = 0; i < 8; i++) begin
            // Check if the current bit of the multiplier is set (1)
            if (B[i]) begin
                // Add the multiplicand to the product at the corresponding shifted position
                temp_product = temp_product + (temp_A << i);
            end
            // Shift the multiplicand (A) left by one bit
            temp_A = temp_A << 1;
        end
        // Assign the final product to the output port
        product = temp_product;
    end

endmodule