// Step 1: Define the module div_16bit with input and output ports
module div_16bit(
    input [15:0] A, // 16-bit dividend
    input [7:0] B,  // 8-bit divisor
    output reg [15:0] result, // 16-bit quotient
    output reg [15:0] odd    // 16-bit remainder
);

// Step 2: Declare registers to store the dividend, divisor, quotient, and remainder
reg [15:0] a_reg; // Register to store the dividend
reg [7:0] b_reg;  // Register to store the divisor
reg [15:0] quotient; // Register to store the quotient
reg [15:0] remainder; // Register to store the remainder

// Step 3: Implement the first always block to update the input registers
always @(*) begin
    // Update a_reg and b_reg with the input values A and B
    a_reg = A; // Step 3a: Update a_reg
    b_reg = B; // Step 3b: Update b_reg
end

// Step 4: Implement the second always block for the division logic
always @(*) begin
    // Initialize the quotient and remainder
    quotient = 0; // Step 4a: Initialize the quotient
    remainder = a_reg; // Step 4b: Initialize the remainder
    
    // Perform the division operation using a while loop
    // Fix: Changed the division logic to use a while loop
    while (remainder >= {b_reg, 8'd0}) begin
        // Increment the quotient
        quotient = quotient + 1; // Step 4c: Increment the quotient
        // Subtract the divisor from the remainder
        remainder = remainder - {b_reg, 8'd0}; // Step 4d: Subtract the divisor
    end
    
    // Assign the final quotient and remainder to the output ports
    result = quotient; // Step 5a: Assign the quotient
    odd = remainder; // Step 5b: Assign the remainder
end

endmodule