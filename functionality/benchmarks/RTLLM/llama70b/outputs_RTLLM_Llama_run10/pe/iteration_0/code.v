module pe (
    input clk,
    input rst,
    input [31:0] a,
    input [31:0] b,
    output [31:0] c
);

// Step 1: Declare the accumulator register
reg [31:0] c_reg; // Register to store the accumulated result

// Step 2: Initialize the register to 0
initial c_reg = 32'd0; // Initialize the register to 0

// Step 3: Implement the always block for clock and reset
always @(posedge clk or posedge rst) begin
    // Step 4: Check the reset condition and set the register to 0 if true
    if (rst) begin
        // Reset the register to  c_reg <= 32'd0;
    end else begin
        // Step 5: Perform the multiplication and accumulation
        // Multiply the input operands a and b
        // Add the product to the current value of the register c_reg
        c_reg <= c_reg + (a * b);
    end
end

// Step 6: Assign the output
assign c = c_reg; // Assign the final accumulated value to the output port c

endmodule