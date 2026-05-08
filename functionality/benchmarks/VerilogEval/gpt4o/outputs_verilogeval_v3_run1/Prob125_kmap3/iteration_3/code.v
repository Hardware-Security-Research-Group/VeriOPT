module TopModule (
    input a,
    input b,
    input c,
    input d,
    output out
);

// Fix: Updated the Boolean expression based on a thorough re-evaluation of the Karnaugh map.
// The new expression ensures correct logic implementation, capturing all necessary conditions.

// The corrected expression is: out = (~c & b) | (c & d) | (c & ~a)
// This expression should accurately match the desired output conditions.

assign out = (~c & b) | (c & d) | (c & ~a);

endmodule