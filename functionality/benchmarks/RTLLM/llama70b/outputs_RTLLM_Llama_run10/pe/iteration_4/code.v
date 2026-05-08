// Module pe: Multiplying Accumulator
// This module multiplies two 32-bit integers and accumulates the result.
module pe(
    input clk, 
    input rst, 
    input [31:0] a, 
    input [31:0] b, 
    output [31:0] c
);

// Register to store the accumulated result
reg [31:0] c_reg;

// Always block for reset and accumulation
// Fix: Modified the always block to only update c_reg on the positive edge of the clock signal.
always @(posedge clk) begin
    // Check reset condition
    // Fix: Moved the reset condition inside the always block to ensure correct reset functionality.
    if (~rst) begin
        // Reset c to 0
        c_reg <= 32'd0;
    end else begin
        // Update c with the product of a and b
        // Fix: Accumulate the values on every positive edge of the clock signal.
        c_reg <= c_reg + (a * b);
    end
end

// Assign the value of c_reg to the output port c
// This assign statement assigns the value of the internal register c_reg
// to the output port c, which is the final accumulated result.
assign c = c_reg;

endmodule