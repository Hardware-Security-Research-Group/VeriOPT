// Step 1: Module Declaration
module multi_8bit(
    input [7:0] A, // First 8-bit input operand (representing a multiplicand)
    input [7:0] B, // Second 8-bit input operand (representing a multiplier)
    output [15:0] product // 16-bit output representing the product of the two 8-bit inputs (A * B)
);

// Step 2: Variable Declaration
reg [15:0] product; // 16-bit variable to store the final product
reg [7:0] temp_A; // 8-bit variable to store the multiplicand A for shifting and adding operations
reg [2:0] i; // 3-bit counter variable to iterate through each bit of the multiplier B

// Step 3: Initialization
always @(A or B) begin
    // Initialize the product variable to 0
    product = 0;
    // Initialize the temp_A variable to the value of A
    temp_A = A;
    
    // Step 4: Multiplication Loop
    for (i = 0; i < 8; i = i + 1) begin
        // Check if the current bit of B is 1
        if (B[i] == 1'b1) begin
            // Add the temp_A to the product at the corresponding shifted position
            product = product + (temp_A << i);
        end
        // Shift the temp_A left by one bit to prepare for the next addition
        temp_A = temp_A << 1;
    end
end

// Step 5: Output Assignment
// The final product value is already assigned to the output port product [15:0] in the always block

endmodule