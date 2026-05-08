// Step 1: Declare the module with specified input and output ports
module TopModule (
    input a,   // Input a
    input b,   // Input b
    input c,   // Input c
    input d,   // Input d
    output out // Output out
);

// Correct Logic Expression from the Karnaugh map
// Fix: Updated the logic expression to correctly match the Karnaugh map
// The previous expressions were incorrect, leading to mismatches in the testbench
assign out = (~c & ~d) | (~a & c) | (b & ~d) | (a & d) | (~b & c);

endmodule