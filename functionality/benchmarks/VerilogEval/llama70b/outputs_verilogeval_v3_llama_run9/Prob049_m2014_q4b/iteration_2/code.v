// Step 1: Declare the module
module TopModule(
    input clk, // clock signal
    input ar,  // asynchronous reset signal
    input d,   // input data
    output reg q // output data
);

// Step 2: Implement the D flip flop logic
// A D flip flop is a simple sequential circuit that stores a bit of information
// It has a clock input, a data input, and an output
// The output is updated on the positive edge of the clock signal
// Step 3: Use a always block for the sequential logic
reg old_clk; // Declare a variable to keep track of the previous state of the clock
// Fix: Initialize the old_clk variable to 0
initial old_clk = 1'b0;
always @(posedge clk or negedge ar) begin
    // Step 4: If the asynchronous reset (ar) is asserted, the output (q) should be reset to 0
    // This is an asynchronous reset, meaning it can reset the output at any time
    if (!ar) begin
        // Reset the output to 0
        q <= 1'b0;
    end
    // Step 4: If the clock signal (clk) has a positive edge, the output (q) should be updated to the value of the input (d)
    else if (clk && !old_clk) begin
        // Update the output on the positive edge of the clock signal
        // This is done by checking for a transition from 0 to 1 in the clock signal
        q <= d;
    end
    // Update the old_clk variable to keep track of the current state of the clock
    // This is necessary to detect the positive edge of the clock signal
    old_clk <= clk;
end

// No need for step 5 in the code as it is for testing the module
endmodule