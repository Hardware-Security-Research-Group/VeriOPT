module div_16bit (
    input [15:0] A,     // 16-bit dividend
    input [7:0] B,      // 8-bit divisor
    output reg [15:0] result, // 16-bit quotient
    output reg [15:0] odd     // 16-bit remainder
);

    // Step 2: Declare internal registers for computation
    reg [15:0] a_reg;          // Register to store the dividend
    reg [7:0] b_reg;           // Register to store the divisor
    reg [15:0] remainder;      // Register to store the current remainder
    reg [15:0] quotient;       // Register to store the resulting quotient
    reg [8:0] temp_dividend;   // Register to store part of the dividend for comparison
    integer i;                 // Loop variable for iterating through dividend bits

    // Step 3: First always block - Load registers with input values
    always @(*) begin
        a_reg = A;  // Load the dividend into a_reg
        b_reg = B;  // Load the divisor into b_reg
    end

    // Step 4: Second always block - Perform the division operation
    always @(*) begin
        // Initialize remainder and quotient to zero
        remainder = 16'd0;
        quotient = 16'd0;

        // Step 4: Iterate over each bit of the dividend
        for (i = 15; i >= 0; i = i - 1) begin
            // Form temp_dividend by shifting remainder left and bringing in next bit of a_reg
            temp_dividend = {remainder[14:0], a_reg[i]};

            // Compare temp_dividend with the divisor (b_reg)
            if (temp_dividend >= b_reg) begin
                // If temp_dividend is greater or equal, set the current bit of quotient to 1
                quotient[i] = 1;
                // Update remainder with the difference
                remainder = temp_dividend - b_reg;
            end else begin
                // If temp_dividend is less, set the current bit of quotient to 0
                quotient[i] = 0;
                // Keep the remainder as is
                remainder = temp_dividend;
            end
        end

        // Step 5: Assign the computed values to outputs
        result = quotient; // Assign computed quotient to result
        odd = remainder;   // Assign computed remainder to odd
    end

endmodule