module TopModule (
    input [5:0] y,  // 6-bit input for state encoding
    input w,        // 1-bit input signal
    output Y2,      // Output corresponding to next-state logic for y[1]
    output Y4       // Output corresponding to next-state logic for y[3]
);

// The module interface is already defined above

// Step 3: Determine Next-State Logic
// - Logic for Y2 (next-state for y[1]) and Y4 (next-state for y[3])

// Step 4: Logic Equations
// - Determine logic for Y2
//   Y2 = (y[0] & ~w) | (y[3] & w)
assign Y2 = (y[0] & ~w) | (y[3] & w);

// - Determine logic for Y4
//   Y4 = (y[1] & w) | (y[2] & w) | (y[4] & w) | (y[5] & w)
assign Y4 = (y[1] & w) | (y[2] & w) | (y[4] & w) | (y[5] & w);

// The logic equations are implemented in the assign statements above

endmodule