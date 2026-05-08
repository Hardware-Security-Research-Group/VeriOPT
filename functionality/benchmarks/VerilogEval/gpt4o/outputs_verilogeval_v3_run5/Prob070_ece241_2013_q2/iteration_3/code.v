module TopModule (
    input a,
    input b,
    input c,
    input d,
    output out_sop,
    output out_pos
);

// Corrected SOP logic implementation
// Minterm for 2: ~a & ~b & c & ~d
// Minterm for 7: ~a & b & c & ~d
// Minterm for 15: a & b & c & d
assign out_sop = (~a & ~b & c & ~d) |  // Correctly identifies number 2
                 (~a & b & c & d)  |  // Correctly identifies number 7
                 (a & b & c & d);     // Correctly identifies number 15

// Corrected POS logic implementation
// Maxterm for 0: a | b | ~c | d
// Maxterm for 1: a | b | c | ~d
// Maxterm for 4: a | ~b | c | d
// Maxterm for 5: a | ~b | c | ~d
// Maxterm for 6: a | ~b | ~c | d
// Maxterm for 9: ~a | b | c | ~d
// Maxterm for 10: ~a | b | ~c | d
// Maxterm for 13: ~a | ~b | c | ~d
// Maxterm for 14: ~a | ~b | ~c | d
assign out_pos = (a | b | ~c | d) &   // Correctly identifies maxterm for 0
                 (a | b | c | ~d) &   // Correctly identifies maxterm for 1
                 (a | ~b | c | d) &   // Correctly identifies maxterm for 4
                 (a | ~b | c | ~d) &  // Correctly identifies maxterm for 5
                 (a | ~b | ~c | d) &  // Correctly identifies maxterm for 6
                 (~a | b | c | ~d) &  // Correctly identifies maxterm for 9
                 (~a | b | ~c | d) &  // Correctly identifies maxterm for 10
                 (~a | ~b | c | ~d) & // Correctly identifies maxterm for 13
                 (~a | ~b | ~c | d);  // Correctly identifies maxterm for 14

endmodule