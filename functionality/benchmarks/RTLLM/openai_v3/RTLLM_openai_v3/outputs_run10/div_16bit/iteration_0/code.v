module div_16bit (
    input [15:0] A,  // 16-bit dividend
    input [7:0] B,   // 8-bit divisor
    output [15:0] result,  // 16-bit quotient
    output [15:0] odd      // 16-bit remainder
);

    // Registers for internal calculations
    reg [15:0] a_reg;      // Register to hold dividend
    reg [7:0] b_reg;       // Register to hold divisor
    reg [15:0] remainder;  // Register to hold intermediate remainder
    reg [15:0] quotient;   // Register to hold the final quotient
    integer bit_position;  // Loop variable for bit position

    // Step 1: Assign Input Values to Registers
    always @* begin
        a_reg = A;  // Assign dividend to a_reg
        b_reg = B;  // Assign divisor to b_reg
    end

    // Step 2: Initialize Variables
    always @* begin
        remainder = 16'b0;  // Initialize remainder to 0
        quotient = 16'b0;   // Initialize quotient to 0

        // Step 3: Iterate Over Each Bit of the Dividend
        for (bit_position = 15; bit_position >= 0; bit_position = bit_position - 1) begin
            // Step 4: Extract and Compare
            remainder = {remainder[14:0], a_reg[bit_position]};  // Left shift remainder and add current bit of a_reg

            if (remainder >= b_reg) begin
                remainder = remainder - b_reg;  // Subtract divisor from remainder
                quotient[bit_position] = 1'b1;  // Set current bit of quotient to 1
            end else begin
                quotient[bit_position] = 1'b0;  // Set current bit of quotient to 0
            end
        end
    end

    // Step 5: Assign Outputs
    assign result = quotient;  // Assign calculated quotient to output result
    assign odd = remainder;    // Assign final remainder to output odd

endmodule