module TopModule(
    input clk,
    input d,
    input r,
    output reg q
);

// Step 1: Declare the module and its ports
// Declaring the module TopModule with input ports clk, d, r, and output port q

// Step 2: Determine the reset condition
// The reset condition is an active high synchronous reset, meaning that when the r input is high, the output q should be reset to 0
// This reset should be synchronous, meaning that it should only occur on the positive edge of the clock signal clk

// Step 3: Implement the D flip-flop logic
// Using a D flip-flop to store the input data d on the positive edge of the clock signal clk
always @(posedge clk) begin
    // Step 3: Implement the reset condition and D flip-flop logic
    if (r) begin
        // If the reset input r is high, reset the output q to 0
        q <= 1'b0;
    end else begin
        // Otherwise, store the input data d in the flip-flop
        q <= d;
    end
end

// Step 4: Assign the output
// The output q is already assigned in the always block above

endmodule