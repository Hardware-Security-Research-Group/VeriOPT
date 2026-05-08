module multi_8bit (
    input [7:0] A,   // First 8-bit input operand (multiplicand)
    input [7:0] B,   // Second 8-bit input operand (multiplier)
    output reg [15:0] product  // 16-bit output representing the product
);

    // Step 1: Declare internal registers
    reg [15:0] product_reg;  // Register to accumulate the product
    reg [15:0] A_reg;        // Register to hold the multiplicand, allowing for shifts
    reg [7:0] B_reg;         // Register to hold the multiplier

    integer i;  // Counter for iterating through the bits of the multiplier

    // Step 2: Initialize registers and process multiplication using shift-and-add
    always @(*) begin
        // Initialize A_reg with the multiplicand, extended to 16 bits
        A_reg = {8'b0, A};
        // Initialize product_reg to 0
        product_reg = 16'b0;
        // Assign B_reg with the value of B
        B_reg = B;
        
        // Step 3: Iterate over each bit of the multiplier
        for (i = 0; i < 8; i = i + 1) begin
            // Step 3a: Check if current bit of B_reg is 1
            if (B_reg[i] == 1'b1) begin
                // Add A_reg to product_reg if bit is 1
                product_reg = product_reg + (A_reg << i);
            end
        end

        // Step 4: Output the final product
        product = product_reg;
    end

endmodule