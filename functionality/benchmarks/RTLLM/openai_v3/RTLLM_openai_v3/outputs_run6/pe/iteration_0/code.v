module pe (
    input clk,           // Clock signal
    input rst,           // Reset signal (active high)
    input [31:0] a,      // 32-bit input operand A
    input [31:0] b,      // 32-bit input operand B
    output reg [31:0] c  // 32-bit output for accumulated result
);

// Step 2: Declare Internal Registers
// Register to store the accumulated result
// This is implicitly done by the output declaration

// Step 3 & Step 4: Implement the Always Block and Reset Logic
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Reset condition: set c to 0
        c <= 32'd0;
    end else begin
        // Step 5: Implement Multiplication and Accumulation Logic
        // Multiply a and b, add the result to c, and update c
        c <= c + (a * b);
    end
end

// Step 6: Finalize the Module
// The module is finalized by correctly assigning the output port `c`
// This is implicitly done by the output declaration

endmodule