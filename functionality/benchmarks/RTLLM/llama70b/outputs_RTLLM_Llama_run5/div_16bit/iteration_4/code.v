// Module name: div_16bit
// Description: 16-bit divider module, the dividend is 16-bit and the divisor is 8-bit in combinational logic.

// Step 1: Module Declaration and Parameter Definition
module div_16bit(
    // Input ports
    input [15:0] A,  // 16-bit dividend
    input [7:0] B,   // 8-bit divisor
    // Output ports
    output reg [15:0] result,  // 16-bit quotient
    output reg [15:0] odd     // 16-bit remainder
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
    // Fix: Check for division by zero error
    if (b_reg == 0) begin
        // Fix: If divisor is zero, set quotient and remainder to zero
        quotient = 0;
        remainder = a_reg;
    end else if (a_reg < b_reg) begin
        // Fix: If dividend is less than divisor, set quotient to zero and remainder to dividend
        quotient = 0;
        remainder = a_reg;
    end else begin
        quotient = 0;
        remainder = a_reg;
        // Fix: Perform the division operation
        if (remainder >= (b_reg << 8)) begin
            quotient = quotient | (1 << 8);
            remainder = remainder - (b_reg << 8);
        end
        if (remainder >= (b_reg << 7)) begin
            quotient = quotient | (1 << 7);
            remainder = remainder - (b_reg << 7);
        end
        if (remainder >= (b_reg << 6)) begin
            quotient = quotient | (1 << 6);
            remainder = remainder - (b_reg << 6);
        end
        if (remainder >= (b_reg << 5)) begin
            quotient = quotient | (1 << 5);
            remainder = remainder - (b_reg << 5);
        end
        if (remainder >= (b_reg << 4)) begin
            quotient = quotient | (1 << 4);
            remainder = remainder - (b_reg << 4);
        end
        if (remainder >= (b_reg << 3)) begin
            quotient = quotient | (1 << 3);
            remainder = remainder - (b_reg << 3);
        end
        if (remainder >= (b_reg << 2)) begin
            quotient = quotient | (1 << 2);
            remainder = remainder - (b_reg << 2);
        end
        if (remainder >= (b_reg << 1)) begin
            quotient = quotient | (1 << 1);
            remainder = remainder - (b_reg << 1);
        end
        if (remainder >= b_reg) begin
            quotient = quotient | (1 << 0);
            remainder = remainder - b_reg;
        end
        // Fix: Assign the final values of quotient and remainder to the output ports
        result = quotient;
        odd = remainder;
    end
end

endmodule