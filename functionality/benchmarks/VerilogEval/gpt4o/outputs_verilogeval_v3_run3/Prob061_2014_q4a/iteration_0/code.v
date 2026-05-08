module TopModule (
    input clk,   // Clock input
    input w,     // Input from the previous stage of the shift register
    input R,     // Value to load
    input E,     // Enable signal for shifting
    input L,     // Load signal
    output reg Q // Output of the current stage
);

// Step 1: Declare the module TopModule with input and output ports

// Step 2: Declare an internal register for the output
// This is already done in the output declaration as 'output reg Q'

// Step 3, 4, 5: Sequential Logic Implementation
always @(posedge clk) begin
    // Step 4: Load and Shift Logic
    if (L) begin
        // If load signal L is asserted, load the value R into Q
        Q <= R;
    end else if (E) begin
        // Else if enable signal E is asserted, shift the input w into Q
        Q <= w;
    end
    // If neither L nor E is asserted, retain the current value of Q
    // This is naturally handled by not assigning Q in the 'else' block
end

// Step 5: Output Assignment
// The output Q is directly driven by the register Q, already declared as output reg

endmodule