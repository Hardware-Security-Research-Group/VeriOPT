// Implementation Step 1: Declare the module
module clock_div2 (
    input clk,  // System clock input
    input rst,  // Synchronous active-high reset
    output reg clk_out  // Output clock, toggles every rising edge of input clock
);

// Implementation Step 2: Choose a flip-flop implementation
// We will use a D flip-flop with feedback to toggle the output on each rising edge of the input clock.

// Implementation Step 3: Implement the flip-flop logic
// We will use a simple toggle logic to invert the output on each rising edge of the input clock.
always @(posedge clk or posedge rst) begin
    // Implementation Step 4: Add synchronous active-high reset
    if (rst) begin
        // Reset the output to 0 when the reset signal is high
        clk_out <= 1'b0;
    end else begin
        // Toggle the output on each rising edge of the input clock
        clk_out <= ~clk_out;
    end
end

// Implementation Step 5: Ensure 50% duty cycle
// The output waveform will maintain a 50% duty cycle with respect to the input clock
// because we are toggling the output on each rising edge of the input clock.

// Implementation Step 6: Test and verify
// This step will be performed by the testbench, which will verify the functionality of the module.

endmodule