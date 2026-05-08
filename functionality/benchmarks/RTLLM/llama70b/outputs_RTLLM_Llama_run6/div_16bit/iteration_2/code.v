// Step 1: Module Declaration
module div_16bit(
    // Input ports
    input [15:0] A, // 16-bit dividend
    input [7:0] B, // 8-bit divisor
    // Output ports
    output reg [15:0] result, // 16-bit quotient
    output reg [15:0] odd // 16-bit remainder
);

// Step 2: Register Declaration
reg [15:0] a_reg; // Register to hold the value of A
reg [7:0] b_reg; // Register to hold the value of B
reg [15:0] quotient; // Register to hold the quotient
reg [15:0] remainder; // Register to hold the remainder

// Step 3: Combinational Logic for Division
// First always block to update a_reg and b_reg
always @(*) begin
    // Update a_reg and b_reg with the values of A and B
    a_reg = A;
    b_reg = B;
end

// Second always block to perform the division
always @(*) begin
    // Initialize quotient and remainder
    quotient = 0;
    remainder = a_reg;
    
    // Fix: Perform division using repeated subtraction
    // Check if the divisor is zero to avoid division by zero error
    if (b_reg!= 0) begin
        while (remainder >= b_reg) begin
            // Subtract the divisor from the remainder
            remainder = remainder - b_reg;
            // Increment the quotient
            quotient = quotient + 1;
        end
    end else begin
        // Handle division by zero error
        quotient = 0;
        remainder = a_reg;
    end
    
    // Assign the calculated quotient and remainder to the output ports
    result = quotient;
    odd = remainder;
end

endmodule