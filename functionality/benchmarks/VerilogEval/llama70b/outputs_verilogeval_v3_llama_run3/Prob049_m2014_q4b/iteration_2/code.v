module TopModule(
    input clk, 
    input ar, 
    input d, 
    output reg q
);

// Step 1: Declare the module and its ports
// The module name is TopModule, and the ports are declared above

// Step 2: Implement the D flip flop logic
// The always block is sensitive to the positive edge of the clk signal
always @(posedge clk) begin
    // Fix 1: Check if the ar signal is high before assigning the value of the input d to the output q
    if (ar) begin
        // If the ar signal is high, assign the value of the input d to the output q
        q <= d;
    end
end

// Step 3: Implement the asynchronous reset logic
// The always block is sensitive to the negative edge of the ar signal
always @(negedge ar) begin
    // Fix 2: Reset the output q to 0 when the ar signal is low
    // If the ar signal is low, reset the output q to
    q <= 1'b0;
end

endmodule