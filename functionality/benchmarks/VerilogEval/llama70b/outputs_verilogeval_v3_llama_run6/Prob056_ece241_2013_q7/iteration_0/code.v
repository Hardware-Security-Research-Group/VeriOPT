module TopModule(
    input clk,
    input j,
    input k,
    output reg Q
);
// Step 1: Declare the module and its ports
// Module TopModule is declared with input ports clk, j, k and output port Q

// Step 2: Define the JK flip-flop logic
// Define the JK flip-flop truth table using if-else statements
reg Qold; // variable to store the previous state of the flip-flop
always @(posedge clk) begin
    // Step 3: Implement the clock edge detection
    // Detect the positive edge of the clk signal to trigger the flip-flop update
    // Step 4: Update the flip-flop state
    // Update the Q output based on the current state Qold and the input values j and k
    if (j == 0 && k == 0) begin
        // Qold (no change)
        Q <= Q;
    end else if (j == 0 && k == 1) begin
        // Reset Q to 0
        Q <= 0;
    end else if (j == 1 && k == 0) begin
        // Set Q to 1
        Q <= 1;
    end else if (j == 1 && k == 1) begin
        // Toggle Q
        Q <= ~Q;
    end
end

// Step 5: Assign the output
// Assign the updated value of Q to the output port
// This is already done in the always block above

endmodule