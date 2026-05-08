module pe(
    input clk,
    input rst,
    input [31:0] a,
    input [31:0] b,
    output reg [31:0] c
);

// Step 1: Declare the module with input and output ports
// The module name is "pe" and it has the following input and output ports:
// - clk: Clock signal used for synchronous operations.
// - rst: Reset signal. Defined as 1 for reset and 0 for reset signal inactive.
// - a: 32-bit input operand A.
// - b: 32-bit input operand B.
// - c: 32-bit output representing the accumulated result.

// Step 2: Declare the register to store the accumulated result
// The module includes a register, c, to store the accumulated result.
// This register will be updated on the positive edge of the clock signal (clk) or the positive edge of the reset signal (rst).

// Step 3: Implement the reset logic
// If the reset signal (rst) is high, indicating a reset condition, the register (c) is set to 0.
// Step 4: Implement the multiplication and accumulation logic
// Inside an always block, the module performs the multiplication and accumulation operation.
// If the reset signal (rst) is low, the module adds the product of the input operands (a and b) to the register (c).
// Step 5: Implement the update logic
// The module updates the register (c) on the positive edge of the clock signal (clk) or the positive edge of the reset signal (rst).
always @(posedge clk or posedge rst) begin
    // Step 3: Implement the reset logic
    if (rst) begin
        // If the reset signal is high, set the register to 0
        c <= 32'd0;
    end else begin
        // Step 4: Implement the multiplication and accumulation logic
        // If the reset signal is low, add the product of the input operands to the register
        c <= c + (a * b);
    end
end

endmodule