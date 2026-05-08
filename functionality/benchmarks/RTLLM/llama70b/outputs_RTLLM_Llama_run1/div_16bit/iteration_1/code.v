module div_16bit(
    input [15:0] A,
    input [7:0] B,
    output reg [15:0] result, // Fix: Changed from wire to reg
    output reg [15:0] odd // Fix: Changed from wire to reg
);

// Step 1: Define parameters and registers
reg [15:0] a_reg; // Register to store the dividend
reg [7:0] b_reg;  // Register to store the divisor
reg [15:0] quotient; // Register to store the quotient
reg [15:0] remainder; // Register to store the remainder

// Step 2: Initialize the quotient and remainder registers to 0
// Fix: Removed unnecessary always block
always @(*) begin
    quotient = 0;
    remainder = 0;
    a_reg = A;
    b_reg = B;
end

// Step 3: Store the input dividend and divisor in separate registers
// This step is already handled in the previous always block

// Step 4: Perform the division operation
// Fix: Combined the two always blocks into one
always @(*) begin
    quotient = 0;
    remainder = 0;
    a_reg = A;
    b_reg = B;
    for (int i = 15; i >= 0; i--) begin
        reg [7:0] dividend_bits;
        if (i >= 8) begin
            // Step 4b: Extract the higher bits of the dividend
            dividend_bits = a_reg[15:8];
        end else begin
            // Step 4c: Extract the lower bits of the dividend
            dividend_bits = {8'd0, a_reg[7:0]};
        end
        // Step 4d: Compare the dividend bits with the divisor
        if (dividend_bits >= b_reg) begin
            // Step 4e: If the dividend bits are greater, set the quotient to 1
            quotient[15-i] = 1;
            // Step 4f: Calculate the difference between the dividend bits and the divisor
            remainder = dividend_bits - b_reg;
        end else begin
            // Step 4g: If the dividend bits are not greater, set the quotient to 0
            quotient[15-i] = 0;
            // Step 4h: Use the dividend bits as the remainder
            remainder = dividend_bits;
        end
        // Step 4i: Concatenate the remainder with the highest remaining 1-bit of the dividend
        if (i >= 8) begin
            a_reg = {remainder, a_reg[7:0]};
        end else begin
            a_reg = {8'd0, remainder};
        end
    end
    // Step 5: Assign the final quotient and remainder to the output ports
    result = quotient;
    odd = remainder;
end

endmodule