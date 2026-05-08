`timescale 1ns/1ns

// Module declaration for the counter
module counter_12 (
    input rst_n,      // Active low reset signal
    input clk,        // Clock signal
    input valid_count,// Signal to enable counting
    output reg [3:0] out // 4-bit output representing the current count value
);

// Step 1: Declare the module and ports
// - Module name: counter_12
// - Inputs: rst_n, clk, valid_count
// - Output: 4-bit reg out

// Step 2: Define necessary registers
// - Use 'out' as a 4-bit register to hold the current count value
// - No additional registers are required for this simple counter design

// Step 3: Implement the always block for counting logic
// - Use an always block with sensitivity to both the clock and reset signals
always @(posedge clk or negedge rst_n) begin
    // Step 3a: Reset Logic
    // - If rst_n is low, reset the counter by setting 'out' to 4'b0000
    if (!rst_n) begin
        out <= 4'b0000;
    end 
    // Step 3b: Counting Logic
    // - If valid_count is high, proceed with counting logic
    else if (valid_count) begin
        // Check if 'out' has reached 11 (4'd11)
        if (out == 4'd11) begin
            // Step 3b.i: Wrap around to reset 'out' to 4'b0000
            out <= 4'b0000;
        end else begin
            // Step 3b.ii: Increment 'out' by 1
            out <= out + 1;
        end
    end
    // Step 3c: Pause Logic
    // - If valid_count is low, 'out' remains unchanged (pausing the counter)
end

endmodule