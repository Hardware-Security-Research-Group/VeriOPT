module clock_div2 (
    input clk,
    input rst,
    output reg clk_out
);

// Step 1: Declare the module and its ports
// The module name is clock_div2, with input ports clk and rst, and output port clk_out

// Step 2: Choose a suitable flip-flop for the design
// We will use a D flip-flop with toggle logic to divide the clock frequency by 2

// Step 3: Implement the D flip-flop with toggle logic
// We will use a reg variable to store the current state of the output clock (clk_out)
reg temp; // temporary variable for toggle logic

// Step 4: Write the Verilog code for the D flip-flop with toggle logic
always @(posedge clk or posedge rst) begin
    // Check for the positive edge of the input clock (clk) and toggle the output clock (clk_out) accordingly
    if (rst) begin
        // If reset is asserted, clear the output clock (clk_out) to 0
        // Step 3: Implement the D flip-flop with toggle logic
        clk_out <= 1'b0;
    end else begin
        // If reset is not asserted, toggle the output clock (clk_out)
        // Step 4: Write the Verilog code for the D flip-flop with toggle logic
        clk_out <= ~clk_out;
    end
end

// Step 5: Ensure a 50% duty cycle for the output waveform
// The toggle logic will be implemented using the reg variable and the always block above

endmodule