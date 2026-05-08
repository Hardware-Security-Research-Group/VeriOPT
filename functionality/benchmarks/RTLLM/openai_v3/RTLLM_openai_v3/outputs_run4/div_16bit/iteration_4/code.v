module div_16bit(
    input [15:0] A,  // 16-bit dividend
    input [7:0] B,   // 8-bit divisor
    output reg [15:0] result, // 16-bit quotient
    output reg [15:0] odd     // 16-bit remainder
);

// Internal registers for storing dividend and divisor
reg [15:0] a_reg;
reg [7:0] b_reg;
reg [7:0] remainder;
reg [15:0] quotient;

// Temporary register for the extracted bits of the dividend
reg [7:0] dividend_bits; // Fix: Declare as reg for use in procedural block

// Always block to initialize registers with input values
always @(*) begin
    // Step 1: Initialize a_reg and b_reg with A and B respectively
    a_reg = A;
    b_reg = B;
end

// Always block for the division logic
always @(*) begin
    // Step 2: Initialize quotient and remainder
    quotient = 16'b0;
    remainder = 8'b0; // Ensure remainder is correctly initialized to 8 bits

    // Step 3: Iterate over each bit of the dividend
    integer i;
    for (i = 15; i >= 0; i = i - 1) begin
        // Step 3a: Extract the higher bits of the current dividend
        dividend_bits = {remainder[6:0], a_reg[i]}; // Ensure correct bit manipulation

        // Step 3b: Compare extracted bits with divisor
        if (dividend_bits >= b_reg) begin
            // Step 3b(i): Set the corresponding bit in quotient to 1
            quotient[i] = 1;
            // Step 3b(ii): Calculate remainder
            remainder = dividend_bits - b_reg; // Direct subtraction to get remainder
        end else begin
            // Step 3b(iii): Set the corresponding bit in quotient to 0
            quotient[i] = 0;
            // Step 3b(iv): Keep the remainder as is
            remainder = dividend_bits; // Use dividend_bits directly
        end
    end

    // Step 4: Assign results to outputs
    result = quotient;
    odd = {8'b0, remainder}; // Concatenate zeros to match the output width
end

endmodule