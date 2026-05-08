module multi_8bit (
    input [7:0] A,        // First 8-bit input operand (multiplicand)
    input [7:0] B,        // Second 8-bit input operand (multiplier)
    output reg [15:0] product // 16-bit output for the product
);

    // Step 1: Declare temporary registers for computation
    reg [15:0] product_temp;  // Temporary register to store intermediate product results
    reg [15:0] multiplicand;  // 16-bit register to hold multiplicand for shifting
    reg [7:0] multiplier;     // Register to store multiplier for bit checking

    integer i; // Integer for looping through the bits of the multiplier

    // Step 1: Initialize registers
    always @(*) begin
        product_temp = 16'd0;    // Initialize product_temp to zero
        multiplicand = {8'd0, A}; // Load A into the lower 8 bits of multiplicand, extend to 16 bits
        multiplier = B;          // Load B into multiplier

        // Step 2: Iterate through each bit of the multiplier
        for (i = 0; i < 8; i = i + 1) begin
            // Step 3: Check if current bit of multiplier is 1
            if (multiplier[i] == 1'b1) begin
                product_temp = product_temp + multiplicand; // Add multiplicand to product_temp
            end
            // Step 4: Shift the multiplicand left by one bit
            multiplicand = multiplicand << 1;
        end

        // Step 5: Assign the final product
        product = product_temp;
    end

endmodule