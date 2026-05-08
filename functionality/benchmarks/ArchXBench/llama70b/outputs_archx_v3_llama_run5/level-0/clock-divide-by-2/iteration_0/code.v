module clock_div2 (
    input clk,
    input rst,
    output reg clk_out
);

// Step 1: Declare the module and its ports
// (already done)

// Step 2: Initialize the output signal
// Initialize the output signal clk_out to 0
initial clk_out = 0;

// Step 3: Implement the T flip-flop or D flip-flop logic
// Implement the T flip-flop logic to toggle the output signal clk_out on each rising edge of the input clock clk
always @(posedge clk) begin
    // Step 4: Implement the synchronous active-high reset
    // Check if the reset signal rst is active
    if (rst) begin
        // If reset is active, clear the output signal clk_out to 0
        clk_out <= 0;
    end else begin
        // If reset is not active, toggle the output signal clk_out
        // Step 5: Ensure a 50% duty cycle for the output waveform
        // The output waveform will maintain a 50% duty cycle with respect to the input clock clk
        clk_out <= ~clk_out;
    end
end

endmodule