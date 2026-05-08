// Step 1: Module Declaration
// Fix: Changed output ports from wire to reg to allow assignment within the module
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
    
    // Step 4: Quotient and Remainder Calculation
    // Iterate over the bits of the dividend
    for (int i = 15; i >= 8; i--) begin
        // Extract the higher bits of remainder matching the bit width of b_reg
        reg [7:0] temp = remainder[15:8];
        
        // Compare the extracted bits with b_reg
        if (temp >= b_reg) begin
            // Set the quotient bit to 1 if the extracted bits are greater
            quotient = quotient | (1 << (i - 8));
            // Calculate the remainder
            remainder = {remainder[7:0], 1'b0} - (b_reg << (i - 8));
        end else begin
            // Set the quotient bit to 0 if the extracted bits are not greater
            // Calculate the remainder
            remainder = {remainder[7:0], 1'b0};
        end
    end
    
    // Assign the calculated quotient and remainder to the output ports
    // Fix: Now we can assign values to result and odd since they are declared as reg
    result = quotient;
    odd = remainder;
end

endmodule