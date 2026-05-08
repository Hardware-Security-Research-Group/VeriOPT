module TopModule(
    input clk, 
    input d, 
    output reg q
);

// Step 1: Declare the module TopModule with input ports clk, d, and output port q
// Step 1a: Define the module name as TopModule
// Step 1b: Specify the input ports clk and d
// Step 1c: Specify the output port q

// Step 2: Implement the D flip-flop logic
// Step 2a: Use an always block sensitive to the positive edge of the clk signal
always @(posedge clk) begin
    // Step 3: Assign the value of d to q
    // Step 3a: Use the non-blocking assignment operator (<=) to assign the value of d to q
    // Step 3b: Ensure that the assignment is done on the positive edge of the clk signal
    q <= d; // Assign the value of d to q on the positive edge of the clk signal
end

// Step 4: Retain the value of q
// Step 4a: The always block will automatically retain the value of q until the next positive edge of the clk signal
// Step 4b: No additional code is needed to retain the value of q

endmodule