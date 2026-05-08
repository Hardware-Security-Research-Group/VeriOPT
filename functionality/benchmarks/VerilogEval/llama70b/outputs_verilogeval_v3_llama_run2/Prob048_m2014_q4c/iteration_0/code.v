module TopModule(
    input clk, 
    input d, 
    input r, 
    output reg q
);

// Step 1: Define the module and its ports
// Module name: TopModule
// Input ports: clk, d, r
// Output port: q

// Step 2: Determine the reset condition
// The reset signal (r) is active high, meaning that when r is 1, the output q should be reset to 0
// The reset condition should be synchronous, meaning that it should only occur on the positive edge of the clock signal (clk)

// Step 3: Implement the D flip flop logic
// The D flip flop should store the value of the input signal d on the positive edge of the clock signal (clk)
// The output signal q should be updated with the stored value

// Step 4: Combine the reset condition and D flip flop logic
// Use an if-else statement to check the reset condition and update the output signal q accordingly
always @(posedge clk) begin
    // Step 4: Check the reset condition
    if (r) begin
        // If the reset signal (r) is 1, reset the output signal q to 0
        q <= 0; // Reset q to 0
    end else begin
        // Otherwise, update the output signal q with the stored value of the input signal d
        q <= d; // Update q with the value of d
    end
end

// Step 5: Write the Verilog code
// The above always block defines the combinational logic
// The posedge keyword specifies the positive edge of the clock signal (clk)
// The if-else statement implements the reset condition and D flip flop logic

endmodule