module TopModule (
    input a,
    input b,
    input c,
    input d,
    output out_sop,
    output out_pos
);

// Corrected SOP logic implementation
// Minterms for output 1 (2, 7, 15):
// 2: ~a & ~b & c & ~d
// 7: ~a & b & c & d
// 15: a & b & c & d
assign out_sop = (~a & ~b & c & ~d) |  // Correctly identifies number 2
                 (~a & b & c & d)  |  // Correctly identifies number 7
                 (a & b & c & d);     // Correctly identifies number 15

// Corrected POS logic implementation
// Maxterms for output 0 (0, 1, 4, 5, 6, 9, 10, 13, 14):
// 0: (a | b | c | d)
// 1: (a | b | c | ~d)
// 4: (a | ~b | c | d)
// 5: (a | ~b | c | ~d)
// 6: (a | ~b | ~c | d)
// 9: (~a | b | c | ~d)
// 10: (~a | b | ~c | d)
// 13: (~a | ~b | c | ~d)
// 14: (~a | ~b | ~c | d)
assign out_pos = (a | b | c | d) &   // Maxterm for 0
                 (a | b | c | ~d) &  // Maxterm for 1
                 (a | ~b | c | d) &  // Maxterm for 4
                 (a | ~b | c | ~d) & // Maxterm for 5
                 (a | ~b | ~c | d) & // Maxterm for 6
                 (~a | b | c | ~d) & // Maxterm for 9
                 (~a | b | ~c | d) & // Maxterm for 10
                 (~a | ~b | c | ~d) &// Maxterm for 13
                 (~a | ~b | ~c | d); // Maxterm for 14

endmodule