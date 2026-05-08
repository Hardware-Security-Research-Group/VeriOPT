module multi_8bit (
    input [7:0] A,         // First 8-bit input operand
    input [7:0] B,         // Second 8-bit input operand
    output reg [15:0] product // 16-bit output representing the product
);

    // Registers for intermediate values and calculation
    reg [15:0] temp_product;   // Step 2: Register for temporary product calculations
    reg [7:0] multiplicand;    // Step 2: Register to hold the multiplicand
    reg [7:0] multiplier;      // Step 2: Register to hold the multiplier
    integer i;                 // Step 2: Loop counter for iteration

    always @(*) begin
        // Step 2: Initial setup
        // Initialize the temporary product to 0
        temp_product = 16'd0;
        // Copy inputs to local registers
        multiplicand = A;
        multiplier = B;

        // Step 3: Shift-and-add multiplication algorithm
        // Iterate over each bit of the multiplier
        for (i = 0; i < 8; i = i + 1) begin
            // Check if the least significant bit of multiplier is 1
            if (multiplier[0] == 1'b1) begin
                // If true, add the multiplicand to the temporary product
                temp_product = temp_product + {8'd0, multiplicand};
            end
            // Shift the multiplicand left by one bit
            multiplicand = multiplicand << 1;
            // Shift the multiplier right by one bit
            multiplier = multiplier >> 1;
        end

        // Step 4: Assign the final product
        // Assign the computed value to the product output
        product = temp_product;
    end

endmodule