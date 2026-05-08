module clock_div2 (
    input clk,    // System clock input
    input rst,    // Synchronous active-high reset
    output reg clk_out  // Output clock, toggles every rising edge of input clock
);

// Step 2: Declare Registers
// Declare a register to hold the state of the output clock signal.
reg reg_clk_out;

// Step 3: Synchronize Clock on Positive Edge
// Use an always block sensitive to the positive edge of the clk input signal.
always @(posedge clk) begin
    // Step 4: Implement Reset Logic
    // Check if the reset (rst) is active (high).
    if (rst) begin
        // If rst is high, set reg_clk_out to 0 to ensure the clock output is cleared.
        reg_clk_out <= 0;
    end else begin
        // Step 5: Implement Toggle Logic
        // If the reset is not active, toggle the state of reg_clk_out.
        reg_clk_out <= ~reg_clk_out;
    end
end

// Step 6: Assign Output
// Assign the value of reg_clk_out to clk_out.
assign clk_out = reg_clk_out;

endmodule