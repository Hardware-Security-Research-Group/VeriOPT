// Step 1: Declare the Module
module multi_8bit(
    input [7:0] A, // First 8-bit input operand
    input [7:0] B, // Second 8-bit input operand
    output reg [15:0] product // 16-bit output representing the product of A and B
);

// Step 2: Initialize Variables
reg [15:0] product_temp; // Temporary register to hold the product

// Step 3: Implement the Shift-and-Add Algorithm
always @(A or B) begin
    // Initialize product_temp to 0 at the start of each multiplication
    // FIX: Initialize product_temp to 0 to avoid any residual values
    product_temp = 0;
    
    // Iterate through each bit of the multiplier B
    for (int i = 0; i < 8; i++) begin
        // Check if the current bit of B is set (1)
        if (B[i]) begin
            // FIX: Add the value of A shifted left by the current bit position to product_temp
            // Instead of shifting A_shifted, shift A directly by the current bit position
            product_temp = product_temp + (A << i);
        end
    end
    
    // Assign the final product to the output product
    // FIX: Assign the final product to the output product after the loop completes
    product <= product_temp;
end

endmodule