// Step 1: Define the Module Interface
module TopModule(
    input  clk,  // Clock signal
    input  d,    // Data input
    input  r,    // Reset signal
    output reg q  // Output of the D flip-flop
);

// Step 2: Implement the D Flip-Flop Logic
always @(posedge clk or posedge r) begin
    // Step 3: Handle Reset Condition
    if (r) begin
        // Reset the output q to 0 when reset signal is high
        q <= 1'b0;
    end else begin
        // Step 4: Ensure Synchronous Reset and normal operation
        q <= d;  // Assign the value of the data input to the output q
    end
end

endmodule