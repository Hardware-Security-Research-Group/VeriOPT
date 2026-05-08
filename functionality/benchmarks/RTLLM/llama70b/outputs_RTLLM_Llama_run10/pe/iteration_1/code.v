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
// Fix: Declared a new reg c_reg to store the accumulated result
//      instead of using the output port c directly.
reg [31:0] c_reg;

// Always block for reset and accumulation
always @(posedge clk or negedge rst) begin
    // Check reset condition
    if (~rst) begin
        // Reset c to 0
        c_reg <= 32'd0;
    end else begin
        // Update c with the product of a and b
        c_reg <= c_reg + (a * b);
    end
end

// Assign the value of c_reg to the output port c
// Fix: Assigned the value of c_reg to the output port c
//      instead of using the output port c directly in the always block.
assign c = c_reg;

endmodule