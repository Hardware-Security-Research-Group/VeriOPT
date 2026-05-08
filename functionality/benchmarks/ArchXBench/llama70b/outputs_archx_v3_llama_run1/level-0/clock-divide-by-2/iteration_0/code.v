// Implementation of the clock_div2 module
module clock_div2 (
    input clk,  // System clock input
    input rst,  // Synchronous active-high reset
    output reg clk_out  // Output clock, toggles every rising edge of input clock
);

// Step 1: Declare the module and inputs/outputs
// The module and ports are already declared above

// Step 2: Choose the implementation approach
// We are using a D flip-flop with feedback to toggle clk_out on each rising edge of clk
// This approach is chosen because it provides a simple and efficient way to divide the clock by 2

// Step 3: Implement the D flip-flop with feedback
// We are using the D flip-flop with feedback to implement the toggle functionality
reg d_ff_out;  // Register to hold the output of the D flip-flop
always @(posedge clk or posedge rst) begin
    // Step 4: Add toggle logic
    // On every positive edge of clk, the output of the D flip-flop should toggle
    if (rst) begin
        // Step 6: Implement the reset logic
        // When rst is high, the output clk_out is cleared to 0
        d_ff_out <= 1'b0;  // Reset the D flip-flop output to 0
    end else begin
        // Toggle the output on every positive edge of clk
        d_ff_out <= ~d_ff_out;  // Toggle the D flip-flop output
    end
end

// Step 5: Assign output
// Assign the output of the D flip-flop to clk_out
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Step 6: Implement the reset logic
        // When rst is high, the output clk_out is cleared to 0
        clk_out <= 1'b0;  // Reset the output to 0
    end else begin
        // Assign the output of the D flip-flop to clk_out
        clk_out <= d_ff_out;  // Assign the D flip-flop output to clk_out
    end
end

// Step 7: Verify the 50% duty cycle
// This step is not implemented in the code as it is a verification step
// However, we can add a comment to note that the output waveform clk_out should maintain a 50% duty cycle with respect to the input clock clk
// Note: The output waveform clk_out should maintain a 50% duty cycle with respect to the input clock clk

endmodule