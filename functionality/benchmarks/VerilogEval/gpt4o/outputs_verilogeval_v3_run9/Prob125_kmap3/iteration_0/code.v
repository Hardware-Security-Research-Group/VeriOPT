module TopModule (
    input a,  // Input a
    input b,  // Input b
    input c,  // Input c
    input d,  // Input d (don't-care condition)
    output out // Output out
);

// Step 1: Implement the simplified Boolean expression
// Based on the Karnaugh map analysis, the expression is: out = ab' + a
// This can be further simplified to just 'a' since 'a' covers all necessary conditions
assign out = a;

endmodule