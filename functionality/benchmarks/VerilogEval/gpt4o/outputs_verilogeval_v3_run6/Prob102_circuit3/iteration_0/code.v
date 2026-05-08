// Module: TopModule
// Description: Implements a combinational circuit based on the given simulation waveforms.

module TopModule (
    input a,    // Input port a
    input b,    // Input port b
    input c,    // Input port c
    input d,    // Input port d
    output q    // Output port q
);

// Step 2: Implement the Logic
// Logical expression derived from the waveforms:
// q = (b AND d) OR c OR (a AND d)

// Step 3: Assign the Output
// Use an assign statement to map the logical expression to the output q.
assign q = (b & d) | c | (a & d);

endmodule