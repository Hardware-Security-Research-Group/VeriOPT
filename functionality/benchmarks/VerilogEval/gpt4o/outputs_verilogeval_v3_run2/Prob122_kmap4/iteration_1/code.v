module TopModule (
    input a,
    input b,
    input c,
    input d,
    output out
);

// Fix: Corrected Boolean Expression
// The initial expression was incorrect. After re-evaluating the Karnaugh map,
// the correct minimal expression is derived using XOR operations for alternating conditions.

// Correct Expression: out = (a ^ c) & (b ^ d)

// Implement the corrected logic for the output
assign out = (a ^ c) & (b ^ d);

endmodule