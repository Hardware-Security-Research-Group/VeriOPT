module div_16bit (
    input [15:0] A,  // 16-bit dividend
    input [7:0] B,   // 8-bit divisor
    output reg [15:0] result, // 16-bit quotient
    output reg [15:0] odd     // 16-bit remainder
);

    // Step 1: Setup Registers
    reg [15:0] a_reg; // Register to hold the dividend
    reg [7:0] b_reg;  // Register to hold the divisor
    reg [15:0] quotient; // Register to build the quotient
    reg [7:0] remainder; // Register to hold the current remainder
    reg [7:0] current_bits; // Register to hold the current bits of the dividend being compared

    integer i; // Loop variable

    // Step 2: Initialize Registers
    always @* begin
        a_reg = A;
        b_reg = B;
        quotient = 16'b0; // Initialize quotient to 0
        remainder = 8'b0; // Initialize remainder to 0

        // Step 3: Division Logic
        for (i = 15; i >= 0; i = i - 1) begin
            // Extract the higher bits of the dividend
            current_bits = {remainder[6:0], a_reg[i]};

            // Compare current_bits with the divisor
            if (current_bits >= b_reg) begin
                quotient[i] = 1'b1; // Set quotient bit to 1
                remainder = current_bits - b_reg; // Calculate new remainder
            end else begin
                quotient[i] = 1'b0; // Set quotient bit to 0
                remainder = current_bits; // Keep current remainder
            end
        end

        // Step 4: Assign Outputs
        result = quotient; // Assign final quotient to result
        odd = {8'b0, remainder}; // Assign final remainder to odd (16-bits)
    end
endmodule