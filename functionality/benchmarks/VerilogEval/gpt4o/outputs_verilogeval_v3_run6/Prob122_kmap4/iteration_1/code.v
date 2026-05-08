module TopModule (
    input a,
    input b,
    input c,
    input d,
    output out
);

// Fix: Corrected boolean expression derived from the Karnaugh map
// The expression is simplified to represent the correct output logic
assign out = (c & ~d) | (~c & d);

endmodule