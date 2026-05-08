// Step 1: Define the module and its ports
module div_16bit (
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

// Step 3: Implement the first always block
// This block updates the values of a_reg and b_reg with the values of A and B, respectively
always @(*) begin
    // Step 3: Update the values of a_reg and b_reg
    a_reg = A; // assign the value of A to a_reg
    b_reg = B; // assign the value of B to b_reg
end

// Step 4: Implement the division logic
// This block performs the division operation
always @(*) begin
    // Step 4: Initialize the quotient and remainder
    quotient = 0; // initialize the quotient to 0
    remainder = a_reg; // initialize the remainder to the value of a_reg

    // Step 4: Check for division by zero
    if (b_reg == 0) begin
        // handle division by zero error
        quotient = 0;
        remainder = a_reg;
    end else begin
        // Step 4: Perform the division operation
        for (int i = 15; i >= 0; i = i - 1) begin
            // Step 4: Extract the higher bits of the dividend
            reg [7:0] temp; // temporary register to store the extracted bits
            temp = remainder[15:8]; // extract the higher 8 bits of the remainder

            // Step 4: Compare the extracted bits with the divisor
            if (temp >= b_reg) begin
                // Step 4: Set the quotient to 1 and update the remainder
                quotient[15-i] = 1; // set the current bit of the quotient to 1
                remainder = (remainder[15:8] - b_reg) << 8 | remainder[7:0]; // update the remainder
            end else begin
                // Step 4: Set the quotient to 0 and update the remainder
                quotient[15-i] = 0; // set the current bit of the quotient to 0
                remainder = remainder << 1; // update the remainder
            end
        end
    end

    // Step 5: Assign the result and remainder
    // This step assigns the quotient and remainder to the result and odd outputs, respectively
    // FIX: Changed output type from wire to reg to allow assignment
    result = quotient; // assign the quotient to the result output
    odd = remainder; // assign the remainder to the odd output
end

// Step 6: Implement the combinational logic
// This step uses bitwise operations and conditional statements to implement the division logic
// The division logic is implemented using a for loop to iterate through the bits of the dividend
// The loop uses bitwise operations to extract the higher bits of the dividend and compare them with the divisor
// The loop uses conditional statements to set the quotient and update the remainder based on the comparison

endmodule