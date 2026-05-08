// Implementation Step 1: Declare the module and its ports
module clock_div2 (
    input clk,  // System clock input
    input rst,  // Synchronous active-high reset
    output reg clk_out  // Output clock, toggles every rising edge of input clock
);

// Implementation Step 2: Implement the T flip-flop or D flip-flop logic
// Using a D flip-flop with feedback to toggle clk_out on each rising edge of clk
reg clk_out_reg;  // Internal register to store the output
always @(posedge clk or posedge rst) begin
    // Implementation Step 3: Add the reset logic
    if (rst) begin
        // On the rising edge of rst, reset clk_out to 0
        clk_out_reg <= 1'b0;
    end else begin
        // Implementation Step 4: Implement the toggle logic
        // On every positive edge of clk, clk_out should toggle
        clk_out_reg <= ~clk_out_reg;
    end
end

// Implementation Step 5: Maintain a 50% duty cycle
// This is inherently maintained by the toggle logic above
assign clk_out = clk_out_reg;

// Implementation Step 6: Minimize resource usage and logic delay
// This implementation uses a simple and efficient D flip-flop with feedback

endmodule