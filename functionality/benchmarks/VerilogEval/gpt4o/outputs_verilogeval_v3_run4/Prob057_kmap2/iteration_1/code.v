// Step 1: Declare the module with specified input and output ports
module TopModule (
    input a,   // Input a
    input b,   // Input b
    input c,   // Input c
    input d,   // Input d
    output out // Output out
);

// Corrected Logic Expression from the Karnaugh map
// Fix: Updated the logic expression to correctly match the Karnaugh map
// The previous expression was incorrect, leading to mismatches in the testbench
assign out = (~c & ~d) | (a & b) | (b & d) | (~a & b & ~c) | (~a & c & d);

endmodule