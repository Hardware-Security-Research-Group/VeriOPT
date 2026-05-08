// Implementation of the clock_div2 module
module clock_div2 (
    input clk,
    input rst,
    output reg clk_out
);

// Step 1.1: Declare the module clock_div2 with the specified input and output ports
// (clk, rst, clk_out)

// Step 2.1: Choose to use a T flip-flop to divide the clock frequency by 2
// Step 2.2: Use the formula clk_out <= ~clk_out on every positive edge of clk
always @(posedge clk or posedge rst) begin
    // Step 3.1: On every positive edge of clk, check if rst is high
    if (rst) begin
        // Step 3.2: If rst is high, clear the output clk_out to 0
        clk_out <= 1'b0;
    end else begin
        // Step 2.2: Use the formula clk_out <= ~clk_out on every positive edge of clk
        clk_out <= ~clk_out;
    end
end

// Step 4.1: The output waveform clk_out should toggle every rising edge of clk to maintain a 50% duty cycle
// This is achieved by the T flip-flop logic implemented above

// Step 5.1: Use the always block to implement the clock divider logic
// This is implemented above

// Step 5.2: Use the posedge keyword to trigger the logic on the rising edge of clk
// This is implemented above

// Step 6.1: Use a testbench to verify the correctness of the clock_div2 module
// This will be implemented separately

endmodule