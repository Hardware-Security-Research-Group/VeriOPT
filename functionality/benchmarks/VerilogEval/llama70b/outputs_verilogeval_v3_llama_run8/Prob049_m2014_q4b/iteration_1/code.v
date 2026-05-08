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
always @(negedge ar) begin
    // If the reset signal ar is low, reset the output q to 0.
    if (~ar) begin
        q <= 1'b0; // Reset the output q to 0 when ar is low
    end
end

// Step 3: Implement the D flip-flop logic
// The positive edge-triggered behavior of the D flip-flop is implemented using the always block.
always @(posedge clk) begin
    // On the positive edge of the clock signal clk, update the output q with the value of the input d.
    if (ar) begin // Check if the reset signal ar is high
        q <= d; // Update the output q with the value of the input d
    end
end

endmodule