module TopModule(
    input clk, 
    input ar, 
    input d, 
    output reg q
);

// Step 1: Define the module interface
// The module name is TopModule, and the input ports are clk, ar, and d.
// The output port is q.

// Step 2: Determine the reset condition
// The asynchronous reset signal ar is used to reset the output q to 0.
// Step 3: Implement the D flip-flop logic
// The positive edge-triggered behavior of the D flip-flop is implemented using the always block.
// Step 4: Combine the reset and D flip-flop logic
// The if-else statement is used to combine the reset condition and the D flip-flop logic.
always @(posedge clk or negedge ar) begin
    // Step 2: Determine the reset condition
    // If ar is low (0), reset the output q to 0.
    if (~ar) begin
        // Reset the output q to 0.
        q <= 1'b0;
    end else begin
        // Step 3: Implement the D flip-flop logic
        // On the positive edge of the clock signal clk, update the output q with the value of the input d.
        q <= d;
    end
end

endmodule