// Module Declaration (Implementation Step 1)
module pe(
    input clk, 
    input rst, 
    input [31:0] a, 
    input [31:0] b, 
    output reg [31:0] c
);

// Register Declaration (Implementation Step 2)
reg [31:0] c_reg; // Register to store the accumulated result

// Always Block for Accumulation (Implementation Step 3)
always @(posedge clk or posedge rst) begin
    // Check the reset condition (Implementation Step 3)
    if (rst) begin
        // Reset the register c to 0 (Implementation Step 3)
        c_reg <= 32'd0;
    end else begin
        // Update the register c by adding the product of a and b to its current value (Implementation Step 3)
        c_reg <= c_reg + (a * b);
    end
end

// Output Assignment (Implementation Step 5)
assign c = c_reg; // Assign the updated value of c to the output port c

endmodule