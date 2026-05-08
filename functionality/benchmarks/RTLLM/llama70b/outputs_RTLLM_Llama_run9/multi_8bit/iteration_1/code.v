module multi_8bit(
    input [7:0] A,
    input [7:0] B,
    output reg [15:0] product
);

// Step 1: Define the module and ports
// Module name: multi_8bit
// Input ports: A [7:0] and B [7:0]
// Output port: product [15:0]
// Define the module and ports as per the problem statement
// The module multi_8bit takes two 8-bit inputs A and B, and produces a 16-bit output product

// Step 2: Initialize variables and registers
reg [15:0] product_reg; // Initialize a 16-bit register to store the final product
reg [7:0] A_reg; // Initialize an 8-bit register to store the multiplicand A
reg [7:0] B_reg; // Initialize an 8-bit register to store the multiplier B
// Initialize variables and registers to store the input values and the final product

// Step 3: Perform multiplication using the shift-and-add method
// Iterate through each bit of the multiplier B
// For each bit that is set (1), add the multiplicand A shifted left by the corresponding bit position to the product
always @(A or B) begin
    // Initialize the product register to 0
    product_reg = 16'd0;
    A_reg = A; // Store the multiplicand A in A_reg
    B_reg = B; // Store the multiplier B in B_reg
    // Initialize the product register and store the input values in the registers
    
    // Iterate through each bit of the multiplier B
    for (int i = 0; i < 8; i++) begin
        // Check if the current bit of B is set (1)
        if (B_reg[i]) begin
            // Step 4: Implement the shifting operation
            // Shift the multiplicand A left by the corresponding bit position
            // FIX: Directly add the shifted value of A to the product_reg
            // Instead of using {8'd0, shifted_A}, use (A_reg << i) to correctly perform the multiplication
            product_reg = product_reg + (A_reg << i); // Add the shifted A to the product
            // This fix ensures that the multiplication is performed correctly
        end
    end
    // Store the final product in the output port product
    product = product_reg;
    // This assignment ensures that the final product is correctly output
end

endmodule