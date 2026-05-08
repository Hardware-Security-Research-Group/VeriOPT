`timescale 1ns/1ns

module pe (
    input clk,           // Clock signal
    input rst,           // Reset signal
    input [31:0] a,      // 32-bit input operand A
    input [31:0] b,      // 32-bit input operand B
    output reg [31:0] c  // 32-bit accumulated result
);

// Implementation Step 2: Register Declaration
// Declare a 32-bit register `c` to store the accumulated result

// Implementation Step 3: Always Block for Synchronous Operations
// Always block triggered on the positive edge of the clock or reset
always @(posedge clk or posedge rst) begin
    // Implementation Step 4: Reset Condition
    // If the reset signal is active, clear the accumulator
    if (rst) begin
        c <= 32'b0; // Set the accumulator to 0
    end else begin
        // Implementation Step 5: Multiplication and Accumulation
        // If reset is not active, perform multiplication and accumulation
        c <= c + (a * b); // Accumulate the result of a * b into c
    end
end

// Implementation Step 6: Output Assignment
// The output `c` is directly connected to the accumulator register `c`

endmodule