module div_16bit (
    input [15:0] A,       // 16-bit dividend
    input [7:0] B,        // 8-bit divisor
    output reg [15:0] result, // 16-bit quotient
    output reg [15:0] odd     // 16-bit remainder
);

// Internal registers
reg [15:0] a_reg;       // Register to hold the current dividend bits being processed
reg [7:0] b_reg;        // Register to hold the divisor
reg [15:0] remainder;   // Register to hold the intermediate remainder
reg [15:0] quotient;    // Register to hold the resulting quotient
reg [15:0] temp_remainder; // Temporary register for remainder calculations

integer i;  // Loop counter

always @* begin
    // Initialize registers
    a_reg = A;
    b_reg = B;
    remainder = 0;
    quotient = 0;

    // Division logic
    for (i = 15; i >= 0; i = i - 1) begin
        // Shift remainder left and bring down the next bit of the dividend
        temp_remainder = {remainder[14:0], a_reg[i]};
        
        // Compare and subtract if possible
        if (temp_remainder[15:8] >= b_reg) begin
            // Fix: Correctly update the temporary remainder and set quotient bit
            temp_remainder[15:8] = temp_remainder[15:8] - b_reg;
            quotient[i] = 1;
        end

        // Fix: Update remainder with the temporary value
        remainder = temp_remainder;
    end

    // Assign outputs
    result = quotient;
    odd = remainder;
end

endmodule