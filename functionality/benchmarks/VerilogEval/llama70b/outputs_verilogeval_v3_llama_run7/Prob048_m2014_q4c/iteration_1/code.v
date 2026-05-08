// Step 1: Define the Module Interface
module TopModule(
    input  clk,  // Clock signal
    input  d,    // Data input
    input  r,    // Reset signal
    output reg q  // Output of the D flip-flop
);

// Step 2: Implement the D Flip-Flop Logic with Synchronous Reset
// Fix: Changed the sensitivity list to only include posedge clk to ensure synchronous reset
always @(posedge clk) begin
    // Step 3: Handle Reset Condition
    // Fix: Check for reset condition only on the positive edge of the clock signal
    if (r) begin
        // Reset the output q to 0 when reset signal is high
        q <= 1'b0;
    end else begin
        // Step 4: Assign the value of the data input to the output q
        q <= d;  // Assign the value of the data input to the output q
    end
end

endmodule