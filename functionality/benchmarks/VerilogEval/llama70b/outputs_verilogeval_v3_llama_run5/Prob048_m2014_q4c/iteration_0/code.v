// Step 1: Declare the module TopModule with the specified ports
module TopModule(
    input  clk,  // Clock signal
    input  d,    // Data input
    input  r,    // Reset signal
    output reg q  // Output of the flip-flop
);

// Step 2: Implement the logic for the D flip-flop, including the synchronous reset
// Step 2a: Check if the reset signal r is high
// Step 2b: If r is high, reset the output q to 0
// Step 2c: If r is not high, assign the value of d to q on the positive edge of clk
always @(posedge clk or posedge r) begin
    // Step 2b: If r is high, reset the output q to 0
    if (r) begin
        q <= 1'b0;  // Reset q to 0 when r is high
    end
    // Step 2c: If r is not high, assign the value of d to q on the positive edge of clk
    else if (clk) begin
        q <= d;  // Assign d to q on the positive edge of clk when r is not high
    end
end

// Step 3: No additional code is needed for this step as it was handled in Step 2
// Step 4: This step is for testing and is not applicable here

endmodule