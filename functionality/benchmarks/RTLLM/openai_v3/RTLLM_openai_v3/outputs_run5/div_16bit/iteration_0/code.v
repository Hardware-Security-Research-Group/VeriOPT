module div_16bit (
    input [15:0] A,  // 16-bit dividend
    input [7:0] B,   // 8-bit divisor
    output reg [15:0] result,  // 16-bit quotient
    output reg [15:0] odd      // 16-bit remainder
);

    // Step 1: Initialize Registers
    reg [15:0] a_reg;  // Register to hold the 16-bit dividend
    reg [7:0] b_reg;   // Register to hold the 8-bit divisor
    reg [15:0] remainder;  // Register to hold the remainder
    reg [15:0] quotient;   // Register to hold the quotient
    reg [15:0] temp_dividend;  // Temporary register for dividend manipulation
    integer i;  // Loop counter for bit processing

    always @(*) begin
        // Step 1: Initialize registers with inputs
        a_reg = A;
        b_reg = B;
        remainder = 0;
        quotient = 0;
        
        // Step 2: Extract and compare bits from dividend
        temp_dividend = a_reg;  // Assign the dividend to a temporary variable

        // Step 3: Iterative Bit Processing
        for (i = 15; i >= 0; i = i - 1) begin
            // Shift left remainder and bring down next bit of dividend
            remainder = {remainder[14:0], temp_dividend[15]};
            temp_dividend = temp_dividend << 1;

            // Compare extracted bits with divisor
            if (remainder[15:8] >= b_reg) begin
                // If greater, set quotient bit to 1 and update remainder
                quotient[i] = 1;
                remainder[15:8] = remainder[15:8] - b_reg;
            end else begin
                // Else, keep quotient bit as 0
                quotient[i] = 0;
            end
        end

        // Step 4: Output Assignment
        result = quotient;  // Assign final quotient to output
        odd = remainder;    // Assign final remainder to output
    end

endmodule