// Step 1: Define the module and its ports
module multi_8bit (
    input [7:0] A, // First 8-bit input operand (representing a multiplicand)
    input [7:0] B, // Second 8-bit input operand (representing a multiplier)
    output [15:0] product // 16-bit output representing the product of the two 8-bit inputs (A * B)
);

// Step 2: Initialize the product register
reg [15:0] product_reg; // 16-bit register to store the product

// Step 3: Implement the multiplication algorithm
always @(A or B) begin
    // Initialize the product register to 0
    product_reg = 16'd0;
    
    // Initialize the multiplicand (A) to be shifted
    reg [7:0] A_shifted = A;
    
    // Iterate through each bit of the multiplier (B) from the least significant bit (LSB) to the most significant bit (MSB)
    for (int i = 0; i < 8; i++) begin
        // Check if the current bit of the multiplier is set (1)
        if (B[i]) begin
            // Add the multiplicand (A) shifted left by the current bit position to the product
            product_reg = product_reg + (A_shifted << i);
        end
        
        // Shift the multiplicand (A) left by one bit to prepare for the next addition
        A_shifted = A_shifted << 1;
    end
    // Fix: Instead of using a non-blocking assignment, 
    // we will use a blocking assignment to assign the value of product_reg to product
    // However, since product is a wire, we will use a continuous assignment
end

// Step 4: Assign the final product to the output
// Fix: Use a continuous assignment to assign the value of product_reg to the output port product
assign product = product_reg; // Assign the final product to the output port product

endmodule