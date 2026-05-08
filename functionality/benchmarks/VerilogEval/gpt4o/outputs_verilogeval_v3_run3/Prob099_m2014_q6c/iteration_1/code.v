module TopModule (
    input [5:0] y,  // 6-bit input for state encoding
    input w,        // 1-bit input signal
    output Y2,      // Output corrected to match testbench expectation for y[1]
    output Y4       // Output corrected to match testbench expectation for y[3]
);

// Fix: Rename output ports from Y1 to Y2 and Y3 to Y4
// - This aligns the module with the testbench expectations

// Step 1: Define the Module Interface
// - Already defined in the module declaration above

// Step 2: State Machine Representation
// - States are represented with one-hot encoding
// - A = 000001, B = 000010, C = 000100, D = 001000, E = 010000, F = 100000

// Step 3: Determine Next-State Logic
// - Logic for Y2 (next-state for y[1]) and Y4 (next-state for y[3])

// Step 4: Logic Equations
// - Determine logic for Y2
//   Y2 = (y[0] & ~w) | (y[3] & w)
assign Y2 = (y[0] & ~w) | (y[3] & w);

// - Determine logic for Y4
//   Y4 = (y[1] & w) | (y[2] & w) | (y[4] & w) | (y[5] & w)
assign Y4 = (y[1] & w) | (y[2] & w) | (y[4] & w) | (y[5] & w);

// Step 5 & 6: Implement the Logic
// - The logic equations are implemented in the assign statements above

endmodule