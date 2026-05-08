module TopModule(
    input clk, 
    input ar, 
    input d, 
    output reg q
);

// Step 1: Declare the module TopModule with the given interface
// The module name is TopModule, and it has input ports clk, ar, and d, and output port q

// Step 2: Implement the D flip flop logic
// Use an always block to describe the behavior of the D flip flop
always @(posedge clk or negedge ar) 
    begin
        // Step 2: Check if the ar signal is active (i.e., ar is 0)
        if (!ar) 
            begin
                // If ar is 0, reset the output q to 0
                q <= 1'b0;
            end
        else 
            begin
                // If ar is 1, check if the clk signal has a positive edge
                // Since this is a posedge clk or negedge ar, we can proceed with the d flip flop logic
                // Assign the value of the input d to the output q
                q <= d;
            end
    end

endmodule