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
// Fix: Removed the unnecessary condition if (clk) begin
//      to allow accumulation on every positive edge of the clock signal.
always @(posedge clk or negedge rst) begin
    // Check reset condition
    if (~rst) begin
        // Reset c to 0
        c_reg <= 32'd0;
    end else begin
        // Fix: Accumulate the values on every positive edge of the clock signal.
        // Update c with the product of a and b
        c_reg <= c_reg + (a * b);
    end
end

// Assign the value of c_reg to the output port c
// This assign statement assigns the value of the internal register c_reg
// to the output port c, which is the final accumulated result.
assign c = c_reg;

endmodule