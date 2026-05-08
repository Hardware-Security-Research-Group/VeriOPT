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
// The reset condition and the D flip-flop logic are combined in a single always block.

// To check if the clock signal is on the rising edge, we need to use a different approach
// because the $rising_edge() function is not supported in Verilog.
reg prev_clk; // Declare a register to store the previous value of the clock signal

// Initialize the prev_clk register to 0
initial begin
    prev_clk = 1'b0; // Initialize prev_clk to 0
end

// Update the prev_clk register on every positive edge of the clock signal
always @(posedge clk) begin
    prev_clk <= clk; // Update prev_clk with the current value of clk
end

always @(posedge clk or negedge ar) begin
    // If the reset signal ar is low, reset the output q to 0.
    if (~ar) begin
        q <= 1'b0; // Reset the output q to 0 when ar is low
    end else if (clk && !prev_clk) begin
        // On the positive edge of the clock signal clk, update the output q with the value of the input d.
        q <= d; // Update the output q with the value of the input d when ar is high and clk is on the positive edge
    end
end

endmodule