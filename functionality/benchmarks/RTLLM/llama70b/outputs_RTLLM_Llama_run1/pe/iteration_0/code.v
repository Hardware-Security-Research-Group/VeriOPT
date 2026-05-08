module pe(
    input clk,
    input rst,
    input [31:0] a,
    input [31:0] b,
    output [31:0] c
);

// Step 1: Module Declaration
// Declare the module pe with input and output ports as specified in the problem statement
// The module should have the following ports: clk, rst, a, b, c
// This step is implemented in the module declaration above

// Step 2: Accumulator Register Declaration
// Declare a 32-bit register c_reg to store the accumulated result
reg [31:0] c_reg; // Implementing Step 2: Accumulator Register Declaration

// Step 3: Always Block for Accumulation
// Create an always block sensitive to the positive edge of the clock signal (clk) or the positive edge of the reset signal (rst)
always @(posedge clk or posedge rst) begin
    // Implementing Step 3: Always Block for Accumulation
    // Check if the reset signal (rst) is high
    if (rst) begin
        // Implementing Step 4: Multiplication and Accumulation - Reset Condition
        // If the reset signal (rst) is high, set the register c_reg to 0
        c_reg <= 32'd0;
    end else begin
        // Implementing Step 4: Multiplication and Accumulation - Non-Reset Condition
        // Update the register c_reg by adding the product of the input operands (a and b) to its current value
        // First, multiply the input operands (a and b)
        // Then, add the product to the current value of the register c_reg
        c_reg <= c_reg + (a * b);
    end
end

// Step 5: Assignment of Output
// Assign the value of the register c_reg to the output port c
// This step is implemented to ensure that the output port c always reflects the current value of the accumulator register c_reg
assign c = c_reg; // Implementing Step 5: Assignment of Output

endmodule