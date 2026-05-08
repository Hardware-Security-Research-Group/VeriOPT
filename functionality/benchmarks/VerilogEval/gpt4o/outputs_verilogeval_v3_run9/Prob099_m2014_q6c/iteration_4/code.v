module TopModule (
    input [5:0] y,     // 6-bit input representing the current state
    input w,           // 1-bit input
    output Y2,         // Output corresponding to signal y[1]
    output Y4          // Output corresponding to signal y[3]
);

    // Logic for Outputs Y2 and Y4 based on one-hot encoding
    // Y2 corresponds to y[1] (State B), Y4 corresponds to y[3] (State D)
    assign Y2 = y[1];  // Y2 is high when in state B
    assign Y4 = y[3];  // Y4 is high when in state D

endmodule