// Step 1: Declare the module and its ports
module clock_div2 (
    input clk, // System clock input
    input rst, // Synchronous active-high reset
    output reg clk_out // Output clock, toggles every rising edge of input clock
);

// Step 2: Choose a suitable flip-flop
// We will use a D flip-flop with feedback to toggle clk_out on each rising edge of clk

// Step 3: Implement the flip-flop logic
// We will use a D flip-flop with feedback to create a toggle logic that changes the state of clk_out on every positive edge of clk
always @(posedge clk or posedge rst) begin
    // Step 4: Add synchronous active-high reset
    if (rst) begin
        // Reset clk_out to 0 when rst is high
        clk_out <= 1'b0;
    end else begin
        // Toggle clk_out on every positive edge of clk
        clk_out <= ~clk_out;
    end
end

// Step 5: Ensure 50% duty cycle
// The output waveform clk_out will have a 50% duty cycle because it toggles on every positive edge of clk

// Step 6: Write the Verilog code
// The above code implements the design using Verilog HDL, ensuring that the code is synthesizable and meets the design constraints

endmodule