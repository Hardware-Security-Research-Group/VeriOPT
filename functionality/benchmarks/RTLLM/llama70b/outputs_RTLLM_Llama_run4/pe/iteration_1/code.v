module pe(
    input clk,
    input rst,
    input [31:0] a,
    input [31:0] b,
    output reg [31:0] c // Declare c as a reg output to fix the redeclaration error
);

// Step 1: Declare the module and its ports
// Module pe with input ports clk, rst, a, b and output port c

// Step 3: Implement the always block for accumulator update
always @(posedge clk or posedge rst) begin
    // Step 3: Check the reset signal
    if (rst) begin
        // Step 3: Reset the accumulator register
        c <= 32'd0; // Reset c to 0 when rst is high
    end else begin
        // Step 4: Multiply and accumulate
        // Step 4: Multiply the input operands (a and b) and add the result to the register (c)
        c <= c + (a * b); // Multiply a and b and add the result to c
    end
end

endmodule