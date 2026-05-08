module div_16bit (
    input [15:0] A,   // 16-bit dividend
    input [7:0] B,    // 8-bit divisor
    output reg [15:0] result, // 16-bit quotient
    output reg [15:0] odd     // 16-bit remainder
);

    // Internal registers
    reg [15:0] a_reg;        // Register to hold the dividend
    reg [7:0] b_reg;         // Register to hold the divisor
    reg [15:0] remainder;    // Register to hold the current remainder
    reg [15:0] quotient;     // Register to hold the current quotient
    integer i;               // Loop iteration variable

    // Step 2: Combinational always block for initial setup
    always @(*) begin
        // Load the dividend and divisor into registers
        a_reg = A;
        b_reg = B;
    end

    // Step 3: Combinational always block for division process
    always @(*) begin
        // **Fix: Initialize remainder with zero**
        remainder = 16'b0;
        // **Fix: Initialize quotient to zero**
        quotient = 16'b0;

        // Loop through each bit of the dividend
        for (i = 15; i >= 0; i = i - 1) begin
            // **Fix: Shift remainder left by 1 and concatenate with the current bit from a_reg**
            remainder = (remainder << 1) | a_reg[i];

            // **Fix: Compare extracted bits with divisor**
            if (remainder >= b_reg) begin
                // If remainder bits are greater or equal
                quotient[i] = 1'b1;  // Set the corresponding bit in quotient
                // **Fix: Update remainder by subtracting the divisor**
                remainder = remainder - b_reg;
            end
        end
    end

    // Step 4: Output assignment
    always @(*) begin
        // **Fix: Assign computed quotient to result**
        result = quotient;
        // **Fix: Assign computed remainder to odd**
        odd = remainder;
    end

endmodule