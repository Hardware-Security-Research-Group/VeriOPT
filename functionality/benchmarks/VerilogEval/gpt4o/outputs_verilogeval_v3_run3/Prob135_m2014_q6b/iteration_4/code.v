module TopModule (
    input [2:0] y,  // 3-bit input to represent current state
    input w,        // 1-bit input for state transition (not used in this module)
    output Y1       // Output which is the second bit of the current state
);

    // Output logic: Y1 is directly derived from the second bit of the input y
    assign Y1 = y[1];  // Assign Y1 based on the input y

endmodule