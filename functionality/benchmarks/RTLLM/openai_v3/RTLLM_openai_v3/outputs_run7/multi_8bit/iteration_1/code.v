module multi_8bit (
    input [7:0] A,         // First 8-bit input operand
    input [7:0] B,         // Second 8-bit input operand
    output reg [15:0] product // 16-bit output representing the product
);

    // Registers for intermediate values and calculation
    reg [15:0] temp_product;   // Register for temporary product calculations
    reg [15:0] multiplicand;   // Changed to 16 bits for alignment with product
    reg [7:0] multiplier;      // Register to hold the multiplier
    integer i;                 // Loop counter for iteration

    always @(*) begin
        // Initialize the temporary product to 0
        temp_product = 16'd0;
        // Initialize multiplicand with A, extending to 16 bits
        multiplicand = {8'd0, A};
        // Copy B to a local register
        multiplier = B;

        // Shift-and-add multiplication algorithm
        for (i = 0; i < 8; i = i + 1) begin
            // Check if the least significant bit of multiplier is 1
            if (multiplier[0] == 1'b1) begin
                // If true, add the multiplicand to the temporary product
                temp_product = temp_product + multiplicand;
            end
            // Shift the multiplicand left by one bit
            multiplicand = multiplicand << 1;
            // Shift the multiplier right by one bit
            multiplier = multiplier >> 1;
        end

        // Assign the final product
        product = temp_product;
    end

endmodule