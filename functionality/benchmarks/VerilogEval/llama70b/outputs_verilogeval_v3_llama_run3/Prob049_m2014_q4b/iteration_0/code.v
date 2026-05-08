module TopModule(
    input clk, 
    input ar, 
    input d, 
    output reg q
);

// Step 1: Declare the module and its ports
// The module name is TopModule, and the ports are declared above

// Step 2: Implement the D flip flop logic
always @(posedge clk or negedge ar) begin
    // Step 3: Implement the asynchronous reset logic
    if (!ar) begin
        // If the ar signal is low, reset the output q to 0
        q <= 1'b0;
    end else if (posedge clk) begin
        // If the clk signal has a positive edge, assign the value of the input d to the output q
        // Step 4: Assign the output q
        q <= d;
    end
end

endmodule