module pe (
    input clk,          // Clock signal
    input rst,          // Reset signal (active high)
    input [31:0] a,     // 32-bit input operand A
    input [31:0] b,     // 32-bit input operand B
    output reg [31:0] c // 32-bit output representing the accumulated result
);

// Step 2: Declare the Register
// Declare a 32-bit register to store the accumulated result
// This register will hold the intermediate and final value of the accumulation
reg [31:0] accumulator;

// Step 3: Implement the Always Block for Accumulation
// This block will be triggered on the positive edge of clk or rst
always @(posedge clk or posedge rst) begin
    // Step 4: Reset Condition
    // If the reset signal is high, reset the accumulator to 0
    if (rst) begin
        accumulator <= 32'b0;
    end else begin
        // Step 5: Multiplication and Accumulation Logic
        // If the reset is not active, compute the product of a and b
        // Add the product to the current value of the accumulator
        accumulator <= accumulator + (a * b);
    end
end

// Step 6: Assign the Accumulated Value to the Output
// Ensure that the accumulated value is continuously assigned to the output c
assign c = accumulator;

endmodule