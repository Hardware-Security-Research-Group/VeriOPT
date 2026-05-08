module pe (
    input clk,          // Clock signal
    input rst,          // Reset signal (active high)
    input [31:0] a,     // 32-bit input operand A
    input [31:0] b,     // 32-bit input operand B
    output reg [31:0] c // 32-bit output representing the accumulated result
);

// Step 2: Register Declaration
// Declare the 32-bit register to store the accumulated result
always @(posedge clk or posedge rst) begin
    // Step 4: Reset Condition
    if (rst) begin
        c <= 32'd0; // If reset is high, set the accumulated result to 0
    end else begin
        // Step 5: Multiplication and Accumulation Logic
        c <= c + (a * b); // If reset is low, accumulate the product of a and b
    end
end

endmodule