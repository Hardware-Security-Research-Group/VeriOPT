module TopModule(
    input  clk, 
    input  d, 
    input  r, 
    output reg q
);

// Step 1: Declare the module TopModule with the given interface
// The module name is TopModule, and the input ports are clk, d, r
// The output port is q, which is declared as a reg type

// Step 2: Determine the type of flip-flop to be implemented
// The problem statement specifies a simple D flip-flop with active high synchronous reset
// This means that the output q will be set to the value of input d on the rising edge of the clock clk, and reset to 0 when the reset input r is high

// Step 3: Implement the D flip-flop logic
// Use an always block to describe the behavior of the flip-flop
// Fix: Changed the sensitivity list to only include the positive edge of clk
// This ensures that the reset condition is checked on the level of r, not the edge
always @(posedge clk) begin
    // Check for the reset condition (r == 1)
    // If reset is high, set the output q to 0
    // Fix: Moved the reset condition inside the always block
    if (r) begin
        // Step 3a: Reset the output q to 0 when reset is high
        q <= 1'b0;
    end else begin
        // Step 3b: Set the output q to the value of input d on the rising edge of the clock clk
        q <= d;
    end
end

endmodule