module div_16bit(
    input [15:0] A,  // 16-bit dividend
    input [7:0] B,   // 8-bit divisor
    output reg [15:0] result, // 16-bit quotient
    output reg [15:0] odd     // 16-bit remainder
);

// Internal registers for storing dividend and divisor
reg [15:0] a_reg;
reg [7:0] b_reg;
reg [15:0] remainder;
reg [15:0] quotient;

// Temporary wire for the extracted bits of the dividend
wire [7:0] dividend_bits;

// Temporary wire to store the difference
wire [8:0] diff; // 1 extra bit for potential borrow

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
    remainder = 16'b0;

    // Step 3: Iterate over each bit of the dividend
    integer i;
    for (i = 15; i >= 0; i = i - 1) begin
        // Step 3a: Extract the higher bits of the current dividend
        // Fix: Ensure correct bit manipulation to add the next bit of a_reg
        dividend_bits = {remainder[6:0], a_reg[i]};

        // Step 3b: Compare extracted bits with divisor
        if (dividend_bits >= b_reg) begin
            // Step 3b(i): Set the corresponding bit in quotient to 1
            quotient[i] = 1;
            // Step 3b(ii): Calculate remainder
            // Fix: Update remainder directly with diff result
            diff = {1'b0, dividend_bits} - {1'b0, b_reg};
            remainder = diff[7:0];
        end else begin
            // Step 3b(iii): Set the corresponding bit in quotient to 0
            quotient[i] = 0;
            // Step 3b(iv): Keep the remainder as is
            // Fix: Use dividend_bits directly for remainder
            remainder = dividend_bits;
        end
    end

    // Step 4: Assign results to outputs
    result = quotient;
    odd = remainder;
end

endmodule