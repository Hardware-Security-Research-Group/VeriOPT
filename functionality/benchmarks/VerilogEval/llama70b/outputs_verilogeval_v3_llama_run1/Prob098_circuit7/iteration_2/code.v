// Step 1: Declare the module TopModule
module TopModule(
    // Input ports
    input clk,
    input a,
    // Output ports
    output reg q = 0 // Initialize q to 0 using the syntax output reg q = 0;
);

// Step 2: Determine the type of the output signal q (reg or wire)
// In this case, we will use a reg for q because it is assigned in an always block

// Step 3: Analyze the simulation waveforms to determine the conditions under which q is set to 1 or 0
// Based on the analysis, q is set to 1 when a transitions from 1 to 0

// Step 4: Based on the analysis, determine the sequential logic required to implement the circuit
// We need to keep track of the previous value of a to detect the transition from 1 to 0
reg prev_a = 0; // Initialize prev_a to 0

// Step 5: Use an always block to implement the sequential logic
always @(posedge clk) begin
    // Step 6: Inside the always block, use if-else statements to check for the conditions under which q should be set to 1 or 0
    if (a == 0 && prev_a == 1) begin
        // Step 7: Set q to 1 when a transitions from 1 to 0
        q <= 1;
    end else if (a == 1 && prev_a == 0) begin
        // Step 8: Set q to 0 when a transitions from 0 to 1
        q <= 0;
    end else if (a == 0 && prev_a == 0) begin
        // Step 9: Set q to 0 when a is 0 and prev_a is 0
        q <= 0;
    end else if (a == 1 && prev_a == 1) begin
        // Step 10: Set q to 0 when a is 1 and prev_a is 1
        q <= 0;
    end
    // Update the previous value of a
    prev_a <= a;
end

endmodule