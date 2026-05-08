// Step 1: Declare the module
module clock_div2 (
    input clk,
    input rst,
    output reg clk_out
);

// Step 2: Choose a toggle flip-flop implementation
// We will use a D flip-flop with feedback to toggle clk_out
reg clk_out_reg; // Register to store the current state of clk_out

// Step 3: Implement the reset logic
// Synchronous active-high reset
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Reset clk_out to 0
        clk_out_reg <= 1'b0;
    end else begin
        // Toggle clk_out on every rising edge of clk
        // Implementation of the toggle logic will be done in the next step
        // Step 4: Implement the toggle logic
        // We will use a D flip-flop with feedback to toggle clk_out
        // The D input will be the inverse of the current state of clk_out
        clk_out_reg <= ~clk_out_reg;
    end
end

// Step 5: Combine the reset and toggle logic
// The reset logic will take precedence over the toggle logic
// No additional code is needed here, as the reset logic is already combined with the toggle logic

// Step 6: Assign the output
// The final value of clk_out will be assigned to the output port
assign clk_out = clk_out_reg;

endmodule