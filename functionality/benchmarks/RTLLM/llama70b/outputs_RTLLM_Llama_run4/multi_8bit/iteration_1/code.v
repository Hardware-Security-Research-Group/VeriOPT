// Step 1: Declare the module and its ports
module multi_8bit (
    input [7:0] A, // First 8-bit input operand (representing a multiplicand)
    input [7:0] B, // Second 8-bit input operand (representing a multiplier)
    output reg [15:0] product // 16-bit output representing the product of the two 8-bit inputs (A * B)
);

    // Step 2: Initialize the product register
    reg [15:0] temp_product; // Declare a 16-bit register to store the product

    // Step 3: Iterate through each bit of the multiplier (B)
    // Step 4: Shift the multiplicand (A) left by one bit
    // Step 5: Continue the process until all bits of the multiplier have been processed
    // Step 6: Assign the final product to the output port
    // Step 7: Implement the logic for adding the multiplicand to the product
    always @(A or B) begin
        // Fix: Initialize the product register to zero at the beginning of the always block
        temp_product = 0; 
        // Iterate through each bit of the multiplier (B) from least significant to most significant
        for (int i = 0; i < 8; i++) begin
            // Check if the current bit of the multiplier is set (1)
            // If the bit is set, add the multiplicand to the product at the corresponding shifted position
            // Fix: Use A instead of temp_A to correctly perform the multiplication
            if (B[i]) begin
                temp_product = temp_product + (A << i);
            end
        end
        // Assign the final product to the output port
        product = temp_product;
    end

endmodule