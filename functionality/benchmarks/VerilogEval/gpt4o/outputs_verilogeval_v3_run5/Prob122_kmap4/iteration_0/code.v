module TopModule (
    input a,
    input b,
    input c,
    input d,
    output out
);

// Implementation Steps:

// Step 1: Identify Minterms from the Karnaugh map
// Minterms where the output is '1':
// (cd = 00, ab = 01): (c'd'ab)
// (cd = 00, ab = 10): (c'da'b)
// (cd = 01, ab = 00): (cda'b')
// (cd = 01, ab = 11): (cda'b)
// (cd = 11, ab = 01): (cdab')
// (cd = 11, ab = 10): (cd'a'b)
// (cd = 10, ab = 00): (cd'a'b')
// (cd = 10, ab = 11): (cda'b)

// Step 2: Derive the Boolean Expression
// out = (c'd'ab) + (c'da'b) + (cda'b') + (cda'b) + (cdab') + (cd'a'b) + (cd'a'b') + (cda'b)

// Step 3: Simplify the Boolean Expression (if possible)
// In this example, the expression is already simplified using the minterms directly.

assign out = (~c & ~d & a & ~b) |  // c'd'ab
             (~c & ~d & ~a & b) |  // c'da'b
             (~c & d & ~a & ~b) |  // cda'b'
             (~c & d & a & b) |    // cda'b
             (c & d & a & ~b) |    // cdab'
             (c & d & ~a & b) |    // cd'a'b
             (c & ~d & ~a & ~b) |  // cd'a'b'
             (c & ~d & a & b);     // cda'b

endmodule