module TopModule(
    input clk, 
    input ar, 
    input d, 
    output reg q
);

// Step 1: Declare the module TopModule with the given interface
// The module name is TopModule, and it has input ports clk, ar, and d, and output port q

// Step 2: Implement the asynchronous reset logic
// Use an always block to describe the behavior of the asynchronous reset
always @(negedge ar) 
    begin
        // If ar is 0, reset the output q to 0
        // Fix: Added separate always block for asynchronous reset
        q <= 1'b0;
    end

// Step 3: Implement the synchronous logic
// Use an always block to describe the behavior of the D flip flop
always @(posedge clk) 
    begin
        // If ar is 1, check if the clk signal has a positive edge
        // Since this is a posedge clk, we can proceed with the D flip flop logic
        if (ar) 
            begin
                // Assign the value of the input d to the output q
                // Fix: Moved the assignment of q inside the if (ar) condition
                q <= d;
            end
    end

endmodule