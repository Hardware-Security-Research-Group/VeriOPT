module multi_8bit (
    input [7:0] A,       // First 8-bit input operand (multiplicand)
    input [7:0] B,       // Second 8-bit input operand (multiplier)
    output reg [15:0] product // 16-bit output representing the product
);

// Internal registers
reg [15:0] product_reg; // Register for storing intermediate and final product
reg [7:0] multiplicand; // Register to hold the value of A
reg [7:0] multiplier;   // Register to hold the value of B
integer i;              // Control variable for iteration

always @(*) begin
    // Step 2: Register Initialization
    // Initialize product_reg to zero
    product_reg = 16'b0;
    // Assign input A to multiplicand
    multiplicand = A;
    // Assign input B to multiplier
    multiplier = B;

    // Step 3: Iterative Multiplication
    // Iterate over each bit of the multiplier (0 to 7)
    for (i = 0; i < 8; i = i + 1) begin
        // Substep 3a: Check current bit of multiplier
        if (multiplier[i] == 1'b1) begin
            // Add shifted multiplicand to product_reg
            product_reg = product_reg + (multiplicand << i);
        end
        // Substep 3b: Shift multiplicand left by one bit for next iteration
    end

    // Step 4: Assign Product
    // Assign the calculated product_reg to the output port product
    product = product_reg;
end

endmodule