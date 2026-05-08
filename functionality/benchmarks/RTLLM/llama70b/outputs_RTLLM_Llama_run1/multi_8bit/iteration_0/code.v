// Step 1: Module Declaration
module multi_8bit(
    input [7:0] A,
    input [7:0] B,
    output reg [15:0] product
);

    // Step 2: Internal Signal Declaration
    reg [15:0] temp_product; // To hold the intermediate results and the final product
    reg [7:0] shifted_A; // To hold the multiplicand (A) during shifting
    integer i; // Loop counter

    // Step 3: Multiplication Logic
    always @(*) begin
        // Initialize the product accumulator to 0
        temp_product = 0;
        
        // Initialize the shifted multiplicand (A) to its original value
        shifted_A = A;
        
        // Iterate through each bit of the multiplier (B)
        for (i = 0; i < 8; i = i + 1) begin
            // Check if the current bit of B is set (1)
            if (B[i] == 1'b1) begin
                // Add the multiplicand (A) shifted left by the corresponding bit position to the product accumulator
                temp_product = temp_product + (shifted_A << i);
            end
            
            // Shift the multiplicand (A) left by one bit for the next iteration
            shifted_A = shifted_A << 1;
        end
        
        // Step 5: Final Product Assignment
        // Assign the final accumulated product to the output port product[15:0]
        product = temp_product;
    end

endmodule