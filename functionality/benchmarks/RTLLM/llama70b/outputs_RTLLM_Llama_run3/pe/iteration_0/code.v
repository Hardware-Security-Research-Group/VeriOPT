module pe(
    input clk,
    input rst,
    input [31:0] a,
    input [31:0] b,
    output [31:0] c
);

// Step 1: Declare the module pe with input and output ports as specified in the problem statement
// Input ports: clk, rst, a, b
// Output ports: c

// Step 2: Declare a register c to store the accumulated result
reg [31:0] c_reg; // The register c is 32 bits wide

// Step 3: Inside an always block, update the register c based on the reset signal (rst) and the input operands (a and b)
always @(posedge clk or posedge rst) begin
    // Step 3a: If the reset signal (rst) is high, set the register c to 0
    if (rst) begin
        c_reg <= 32'd0;
    end else begin
        // Step 3b: If the reset signal (rst) is low, add the product of the input operands (a and b) to the register c
        // Step 4: Implement the multiplication and accumulation operation inside the always block
        c_reg <= c_reg + (a * b); // Multiply the input operands (a and b) using the * operator and add the product to the register c
    end
end

// Step 5: Assign the updated value of the register c to the output port c
assign c = c_reg; // Assign the updated value of the register c to the output port c

endmodule