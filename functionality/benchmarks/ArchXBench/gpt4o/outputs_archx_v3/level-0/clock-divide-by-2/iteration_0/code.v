// Step 1: Declare the module
module clock_div2 (
    input clk,
    input rst,
    output reg clk_out
);

// Step 2: Choose the flip-flop type and Step 3: Implement the D flip-flop with feedback
// Using a D flip-flop with feedback to toggle the clk_out signal
always @(posedge clk or posedge rst) begin
    // Step 4: Add synchronous reset
    if (rst) begin
        // Reset clk_out to 0 when rst is high
        clk_out <= 1'b0;
    end else begin
        // Step 5: Ensure 50% duty cycle
        // The D flip-flop with feedback inherently produces a 50% duty cycle output
        // Toggle clk_out on each rising edge of clk
        clk_out <= ~clk_out;
    end
end

// No need for additional steps, the above always block covers all requirements

endmodule