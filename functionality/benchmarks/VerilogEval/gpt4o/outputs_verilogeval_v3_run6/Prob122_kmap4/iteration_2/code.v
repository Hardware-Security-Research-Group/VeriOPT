module TopModule (
    input a,
    input b,
    input c,
    input d,
    output out
);

// Fix: Corrected boolean expression derived from the accurate Karnaugh map analysis
// The expression correctly represents the conditions where the output should be 1
assign out = (~c & ~d & b) | (~c & d & ~b) | (c & ~d & a) | (c & d & ~a);

endmodule