// Step 1: Module Declaration
module pe(
    input clk,
    input rst,
    input [31:0] a,
    input [31:0] b,
    output [31:0] c
);

// Step 2: Register Declaration
reg [31:0] c_reg; // Register to store the accumulated result

// Step 3: Always Block for Accumulation
always @(posedge clk or posedge rst) begin
    // Step 3.1: Check if the reset signal is high
    if (rst) begin
        // Step 3.1.1: Initialize the register c_reg to 0
        c_reg <= 32'd0;
    end else begin
        // Step 3.2: Update the register c_reg
        // Step 3.2.1: Perform the multiplication of the input operands a and b
        // Step 3.2.2: Add the product to the current value of the register c_reg
        c_reg <= c_reg + (a * b);
    end
end

// Step 4: Output Assignment
// Step 4.1: Assign the value of the register c_reg to the output port c
assign c = c_reg;

endmodule