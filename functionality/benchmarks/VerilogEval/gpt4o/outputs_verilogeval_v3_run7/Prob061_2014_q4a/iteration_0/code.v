module TopModule (
    input clk,      // Clock input
    input w,        // Input from the previous stage of the shift register
    input R,        // Value to load
    input E,        // Enable signal for shifting
    input L,        // Load signal
    output reg Q    // Output of the current stage
);

// Step 2: Register Declaration
// Declare a register Q to hold the current state of the shift register stage
reg Q;

// Step 3: Always Block for Sequential Logic
// Use an always block triggered on the positive edge of clk
always @(posedge clk) begin
    // Substep 3a: Load Logic
    // Check if the load signal L is asserted
    if (L) begin
        // Load R into Q
        Q <= R;
    end
    // Substep 3b: Shift Logic
    else if (E) begin
        // Shift the input w into Q
        Q <= w;
    end
    // If E is low, maintain the current value of Q
    // No action needed as Q retains its value
end

// Step 4: Output Assignment
// The output Q is directly driven by the register Q
// This is already handled by the output reg declaration

endmodule