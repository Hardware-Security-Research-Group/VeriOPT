module div_16bit (
    input [15:0] A,  // 16-bit dividend
    input [7:0] B,   // 8-bit divisor
    output reg [15:0] result,  // 16-bit quotient
    output reg [15:0] odd      // 16-bit remainder
);

    // Internal registers
    reg [15:0] a_reg;  // Register to hold the 16-bit dividend
    reg [7:0] b_reg;   // Register to hold the 8-bit divisor
    reg [15:0] remainder;  // Register to hold the remainder
    reg [15:0] quotient;   // Register to hold the quotient
    reg [31:0] dividend_extended;  // Extended register for bit manipulation
    integer i;  // Loop counter for bit processing

    always @(*) begin
        // Initialize registers with inputs
        a_reg = A;
        b_reg = B;
        remainder = 0;
        quotient = 0;
        // Extend dividend to 32 bits to facilitate bit manipulation
        dividend_extended = {A, 16'b0};  

        // Sequential Bit Processing - Fix: Use extended dividend for shifting
        for (i = 31; i >= 16; i = i - 1) begin
            // Fix: Correctly shift remainder and bring down next bit of extended dividend
            remainder = {remainder[14:0], dividend_extended[i]};
            // Fix: Properly update remainder and set quotient bit based on comparison
            if (remainder >= b_reg) begin
                remainder = remainder - b_reg;
                quotient[i-16] = 1;
            end else begin
                quotient[i-16] = 0;
            end
        end

        // Assign outputs
        result = quotient;  // Assign final quotient to output
        odd = remainder;    // Assign final remainder to output
    end

endmodule