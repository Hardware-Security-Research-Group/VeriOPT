// Module: TopModule
// Description: Implements a combinational circuit based on the corrected simulation waveforms.

module TopModule (
    input a,    // Input port a
    input b,    // Input port b
    input c,    // Input port c
    input d,    // Input port d
    output q    // Output port q
);

// Fix: Corrected Logical Expression from the waveforms:
// Removed the condition where c alone drives q to 1.
// q = (b AND d) OR (a AND d)
assign q = (b & d) | (a & d);

endmodule