module TopModule (
    input a,
    input b,
    input c,
    input d,
    output out
);

// Step 1: Derive Logic Expression
// The Karnaugh map groups and simplification yield the following logic expression:
// out = (~c & ~d) | (~b & ~d) | (c & b) | (c & ~a & d)

// Step 2: Implement the Logic Expression

// Step 3: Implement the Module
// The following assignment implements the derived logic expression:
assign out = (~c & ~d) | (~b & ~d) | (c & b) | (c & ~a & d);

endmodule