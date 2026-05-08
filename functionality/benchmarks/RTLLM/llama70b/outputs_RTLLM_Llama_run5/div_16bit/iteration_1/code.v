// Module name: div_16bit
// Description: 16-bit divider module, the dividend is 16-bit and the divisor is 8-bit in combinational logic.

// Step 1: Module Declaration and Parameter Definition
module div_16bit(
    // Input ports
    input [15:0] A,  // 16-bit dividend
    input [7:0] B,   // 8-bit divisor
    // Output ports
    output reg [15:0] result,  // 16-bit quotient // Fix: Declared result as output reg instead of output wire
    output reg [15:0] odd     // 16-bit remainder // Fix: Declared odd as output reg instead of output wire
);

// Step 2: Register Declaration
reg [15:0] a_reg;  // Register to store the input value A
reg [7:0] b_reg;   // Register to store the input value B
reg [15:0] quotient;  // Register to store the quotient of the division operation
reg [15:0] remainder;  // Register to store the remainder of the division operation

// Step 3: First Always Block
// This always block is a combinational block triggered by any change in the input values A and B.
// It updates the values of a_reg and b_reg with the values of A and B, respectively.
always @(*) begin
    // Update the values of a_reg and b_reg
    a_reg = A;
    b_reg = B;
end

// Step 4: Second Always Block
// This always block is also a combinational block triggered by any change in the input values A and B.
// It implements the division logic and updates the values of result and odd with the final values of quotient and remainder, respectively.
always @(*) begin
    if (b_reg == 0) begin
        // Handle division by zero error
        quotient = 0;
        remainder = a_reg;
    end else begin
        quotient = 0;
        remainder = a_reg;
        for (int i = 15; i >= 0; i--) begin
            if (remainder[15:8] >= b_reg) begin
                quotient[i] = 1;
                remainder = {remainder[7:0], 1'b0} - {b_reg, 8'b0};
            end else begin
                remainder = {remainder[7:0], 1'b0};
            end
        end
        // Check for overflow
        if (quotient > 16'hFFFF) begin
            quotient = 16'hFFFF;
        end
        // Check for underflow
        if (remainder < 0) begin
            remainder = 0;
        end
        result = quotient; // Assigning value to result
        odd = remainder; // Assigning value to odd
    end
end

endmodule