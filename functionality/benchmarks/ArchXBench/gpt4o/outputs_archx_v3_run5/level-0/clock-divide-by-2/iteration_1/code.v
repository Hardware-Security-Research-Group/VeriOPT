// Module Declaration
module clock_div2 (
    input clk,    // System clock input
    input rst,    // Synchronous active-high reset
    output clk_out // Output clock, toggles every rising edge of input clock
);

// Fix: Declare clk_out as a register inside the module instead of using 'output reg' in the port list
// This will enable clk_out to store state information across clock cycles
reg clk_out;

// Step 3: Implement the Always Block for Clock Division
// Always block triggered on the positive edge of the system clock
always @(posedge clk) begin
    // Substep 3a: Implement Synchronous Reset
    // Check if the reset signal is asserted
    if (rst) begin
        // If reset is high, set clk_out to 0
        // This ensures the output is reset to a known state
        clk_out <= 1'b0;
    end else begin
        // Substep 3b: Toggle Logic for Clock Division
        // If reset is not asserted, toggle the value of clk_out
        // This operation divides the input clock by 2
        clk_out <= ~clk_out;
    end
end

// Step 5: Output Assignment
// clk_out is used as the output signal
// The output waveform maintains a 50% duty cycle with respect to the input clock

endmodule