module TopModule(
    input clk, 
    input ar, 
    input d, 
    output reg q
);

// Step 1: Declare the module TopModule with the given interface
// The module name is TopModule, and it has input ports clk, ar, and d, and output port q

// Step 2: Initialize the output q to 0
// Fix: Added initial block to initialize the output q
initial 
    q = 1'b0;

// Step 3: Implement the D flip flop logic with asynchronous reset
// Use two separate always blocks to describe the behavior of the D flip flop
// Fix: Modified the always blocks to use separate sensitivity lists
always @(posedge clk) 
    begin
        // If ar is 1, assign the value of the input d to the output q
        // Fix: Added conditional statement to check the ar signal
        if (ar) 
            q <= d;
    end

always @(negedge ar) 
    begin
        // If ar is 0, reset the output q to 0
        // Fix: Added separate always block for asynchronous reset
        q <= 1'b0;
    end

endmodule