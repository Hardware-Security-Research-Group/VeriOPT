module TopModule (
    input [5:0] y,     // 6-bit input representing the current state
    input w,           // 1-bit input
    output Y2,         // Fix: Updated to match expected output port name Y2
    output Y4          // Fix: Updated to match expected output port name Y4
);

    // Fix: Updated Next-State Logic for Outputs
    // Derive the equations for Y2 and Y4 based on one-hot encoding
    // Y2 corresponds to y[1] (State B), Y4 corresponds to y[3] (State D)
    // Using one-hot encoding, we directly map the bit positions to outputs
    assign Y2 = y[1];  // Y2 is high when in state B
    assign Y4 = y[3];  // Y4 is high when in state D

endmodule