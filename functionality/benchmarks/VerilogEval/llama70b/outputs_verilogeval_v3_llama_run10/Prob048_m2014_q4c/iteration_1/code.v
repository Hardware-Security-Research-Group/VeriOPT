module TopModule(
    input  clk,
    input  d,
    input  r,
    output reg q
);

// Step 1: Define the module and its ports
// The module TopModule is defined with the required input and output ports: clk, d, r, and q.

// Step 2: Determine the D flip-flop behavior
// The module should implement a simple D flip-flop with active high synchronous reset.

// Step 3: Implement the D flip-flop logic
// Use an always block to describe the behavior of the D flip-flop.
// Fix suggested by evaluator: Change the sensitivity list to posedge clk
// This ensures that the always block is only triggered on the rising edge of the clock
always @(posedge clk) begin
    // Step 3: Implement the D flip-flop logic
    // If the reset condition is true, assign 0 to the output q.
    if (r) begin
        // Reset the output q to 0 when the reset input r is 1.
        q <= 1'b0;
    end else begin
        // Otherwise, assign the value of the input d to the output q.
        q <= d;
    end
end

// No additional steps are required.

endmodule