module div_16bit(
    input [15:0] A,
    input [7:0] B,
    output [15:0] result,
    output [15:0] odd
);

// step1: Declare the module div_16bit with input and output ports as specified in the ports statement
// The module has input ports A (16-bit dividend) and B (8-bit divisor), and output ports result (16-bit quotient) and odd (16-bit remainder)

// step2: Declare registers a_reg and b_reg to store the values of A and B, respectively
reg [15:0] a_reg;
reg [7:0] b_reg;
reg [15:0] result_reg;
reg [15:0] odd_reg;

// step3: Inside the first always block, update the values of a_reg and b_reg with the values of A and B, respectively
always @(*) begin
    // This block will be triggered by any change in the input values A and B
    a_reg = A; // Update the value of a_reg with the value of A
    b_reg = B; // Update the value of b_reg with the value of B
end

// step4: Inside the second always block, perform the division operation using the values of a_reg and b_reg
always @(*) begin
    // Perform the division operation using the values of a_reg and b_reg
    reg [7:0] temp;
    reg [15:0] quotient;
    reg [15:0] remainder;
    quotient = 0; // Initialize the quotient to 0
    remainder = a_reg; // Initialize the remainder to the value of a_reg
    // Repeat the process until all bits of a_reg are processed
    for (int i = 15; i >= 0; i = i - 8) begin
        if (i < 8) begin
            // If the current bit position is less than 8, extract the lower 8 bits of the remainder
            temp = {8'd0, remainder[7:0]};
        end else begin
            // Otherwise, extract the higher 8 bits of the remainder
            temp = remainder[15:8];
        end
        // Compare the extracted bits with the divisor
        if (temp >= b_reg) begin
            // If the extracted bits are greater than or equal to the divisor, set the corresponding bit of the quotient to 1
            quotient[15 - (i / 8)] = 1;
            // Update the remainder by subtracting the divisor from the extracted bits
            remainder = {remainder[15:8], temp - b_reg};
        end else begin
            // Otherwise, update the remainder by concatenating the extracted bits with the remaining bits of the remainder
            remainder = {remainder[15:8], temp};
        end
    end
    result_reg = quotient; // Assign the quotient to the result register
    odd_reg = remainder; // Assign the remainder to the odd register
end

// step5: Assign the result and odd to the output ports
assign result = result_reg; // Assign the result register to the result output port
assign odd = odd_reg; // Assign the odd register to the odd output port

endmodule