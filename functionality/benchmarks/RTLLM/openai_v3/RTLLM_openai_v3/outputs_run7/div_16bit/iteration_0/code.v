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

integer i;  // Loop counter

always @* begin
    // Step 2: Initialize Registers
    // Initialize a_reg with dividend A and b_reg with divisor B
    a_reg = A;
    b_reg = B;
    
    // Initialize quotient and remainder to zero
    remainder = 0;
    quotient = 0;

    // Step 3: Division Logic
    // Loop through each bit of the dividend from MSB to LSB
    for (i = 15; i >= 0; i = i - 1) begin
        // Step 3.1: Extract the higher bits of the dividend
        // Shift remainder left and bring down the next bit of the dividend
        remainder = {remainder[14:0], a_reg[i]};
        
        // Step 3.2: Compare the extracted bits with the divisor
        if (remainder[15:8] >= b_reg) begin
            // If the extracted bits are greater or equal, set the quotient bit and update remainder
            remainder[15:8] = remainder[15:8] - b_reg;
            quotient[i] = 1;
        end
        // Else, the quotient bit remains 0
    end

    // Step 4: Assign Output
    // Assign computed quotient and remainder to the output ports
    result = quotient;
    odd = remainder;
end

endmodule