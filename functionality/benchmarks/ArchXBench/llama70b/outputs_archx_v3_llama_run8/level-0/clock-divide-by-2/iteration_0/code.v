module clock_div2 (
    input clk,
    input rst,
    output reg clk_out
);

// Implementation Step 1: Reset Logic
// Implement a synchronous active-high reset logic to clear the output clock (clk_out) to 0 when the reset signal (rst) is high.
always @(posedge clk or posedge rst) begin
    // If reset is high, clear the output clock (clk_out) to 0
    if (rst) begin
        clk_out <= 1'b0;
    end
    // Implementation Step 2: Toggle Logic
    // Implement a toggle logic using a T flip-flop or a D flip-flop with feedback to toggle the output clock (clk_out) on every rising edge of the input clock (clk)
    else begin
        // Toggle the output clock (clk_out) on every rising edge of the input clock (clk)
        clk_out <= ~clk_out;
    end
end

// No additional code is required for Implementation Steps 3 and 4, as they are inherently maintained by the toggle logic and the reset logic

endmodule