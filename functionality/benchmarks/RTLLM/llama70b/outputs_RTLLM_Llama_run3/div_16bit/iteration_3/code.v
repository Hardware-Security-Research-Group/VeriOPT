// Step 1: Define the module and its ports
module div_16bit(
    input [15:0] A, // 16-bit dividend
    input [7:0] B,  // 8-bit divisor
    output reg [15:0] result, // 16-bit quotient
    output reg [15:0] odd // 16-bit remainder
);

// Step 2: Initialize registers and wires
reg [15:0] a_reg; // register to store the value of A
reg [7:0] b_reg; // register to store the value of B
reg [15:0] quotient; // register to store the quotient
reg [15:0] remainder; // register to store the remainder

// Step 3: First always block - Update registers
always @(*) begin
    // Update a_reg with the value of A
    a_reg = A;
    // Update b_reg with the value of B
    b_reg = B;
end

// Step 4: Second always block - Perform division
always @(*) begin
    // Check for division by zero
    if (b_reg == 0) begin
        quotient = 0;
        remainder = a_reg;
    end else if (a_reg < (b_reg << 8)) begin
        quotient = 0;
        remainder = a_reg;
    end else begin
        // Initialize quotient and remainder
        quotient = 0;
        remainder = a_reg;

        // Perform division
        for (int i = 15; i >= 8; i = i - 1) begin
            // Extract the higher bits of remainder, matching the bit width of b_reg
            reg [7:0] temp = remainder[15:8];
            
            // Compare these bits with b_reg: if the bits are greater, set the quotient bit to 1, otherwise set it to 0
            if (temp >= b_reg) begin
                quotient[15 - i] = 1;
                // Calculate the difference between the extracted bits and b_reg, and update remainder
                remainder = {remainder[7:0], 1'b0} - {b_reg, 8'b0};
            end else begin
                quotient[15 - i] = 0;
                // Update remainder
                remainder = {remainder[7:0], 1'b0};
            end
        end

        // Update result with the final quotient
        // Fix: Changed result from wire to reg to allow assignment
        result = quotient;
        // Update odd with the final remainder
        // Fix: Changed odd from wire to reg to allow assignment
        odd = remainder;
    end
end

endmodule