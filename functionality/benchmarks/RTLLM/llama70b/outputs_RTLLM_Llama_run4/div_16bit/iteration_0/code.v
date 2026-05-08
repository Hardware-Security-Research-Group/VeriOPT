// Module Declaration: Declare the module div_16bit with input ports A (16-bit) and B (8-bit), 
// and output ports result (16-bit) and odd (16-bit).
module div_16bit (
    input [15:0] A,
    input [7:0] B,
    output reg [15:0] result,
    output reg [15:0] odd
);

// Register Declaration: Declare two registers, a_reg and b_reg, to store the input values A and B, respectively.
reg [15:0] a_reg;
reg [7:0] b_reg;
reg [15:0] quotient;
reg [15:0] remainder;

// First Always Block: Create a combinational always block that updates the values of a_reg and b_reg 
// with the values of A and B, respectively, whenever there is a change in the input values.
always @(*) begin
    // Update the values of a_reg and b_reg with the values of A and B, respectively.
    a_reg = A;
    b_reg = B;
end

// Second Always Block: Create another combinational always block that performs the division operation 
// using the values of a_reg and b_reg.
always @(*) begin
    // Initialize the quotient and remainder registers.
    quotient = 0;
    remainder = a_reg;
    
    // Division Logic: Implement the division logic as follows:
    // - Extract the higher bits of a_reg, matching the bit width of b_reg.
    // - Compare these bits with b_reg: if the bits are greater, set the quotient to 1, otherwise set it to 0, 
    //   and use the difference as the remainder.
    // - Concatenate the remainder with the highest remaining 1-bit of a_reg, and repeat the process until 
    //   all bits of a_reg are processed.
    for (int i = 15; i >= 8; i--) begin
        // Compare the higher bits of remainder with b_reg.
        if (remainder[15:8] >= b_reg) begin
            // Set the quotient to 1 if the bits are greater.
            quotient[15 - i] = 1;
            // Use the difference as the remainder.
            remainder = {remainder[7:0], 1'b0} - {b_reg, 8'b0};
        end else begin
            // Otherwise, concatenate the remainder with the highest remaining 1-bit of a_reg.
            remainder = {remainder[7:0], 1'b0};
        end
    end
    
    // Output Assignment: Assign the quotient and remainder to the output ports result and odd, respectively.
    result = quotient;
    odd = remainder;
end

endmodule