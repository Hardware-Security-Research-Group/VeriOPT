module TopModule (
    input a,
    input b,
    input c,
    input d,
    output out
);

    // Step 1: Analyze the Karnaugh Map (done during planning)

    // Step 2: Derive the Logical Expression
    // Minterms where the output `out` is `1`:
    // c'd'ab + c'da'b + cda'b' + cda'b + cd'ab + cd'a'b + c'd'ab' + c'da'b

    // Step 3: Simplify the Expression (simplified manually during planning)
    // out = c'd'ab + c'da'b + cda'b' + cda'b + cd'ab + cd'a'b + c'd'ab' + c'da'b

    // Step 4: Implement the Logic in Verilog
    assign out = (~c & ~d & a & b) | // c'd'ab
                 (~c & d & a & ~b) | // c'da'b
                 (c & d & ~a & ~b) | // cda'b'
                 (c & d & ~a & b) |  // cda'b
                 (c & ~d & a & b) |  // cd'ab
                 (c & ~d & ~a & b) | // cd'a'b
                 (~c & d & a & ~b) | // c'da'b
                 (~c & d & ~a & b);  // c'd'ab'

endmodule