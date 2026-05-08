module TopModule (
    input a,
    input b,
    input c,
    input d,
    output out_sop,
    output out_pos
);

// Further minimize SOP logic with "don't care" consideration
// Minterms for output 1 (2, 7, 15):
// 2: ~a & ~b & c & ~d
// 7: ~a & b & c & ~d
// 15: a & b & c & d
assign out_sop = (~a & ~b & c & ~d) |  // Minterm for 2
                 (~a & b & c & ~d)  | // Minterm for 7
                 (a & b & c & d);     // Minterm for 15

// Further minimize POS logic with "don't care" consideration
// Maxterms for output 0 (0, 1, 4, 5, 6, 9, 10, 13, 14):
// 0: a | b | c | d
// 1: a | b | c | ~d
// 4: a | ~b | c | d
// 5: a | ~b | c | ~d
// 6: a | ~b | ~c | d
// 9: ~a | b | c | ~d
// 10: ~a | b | ~c | d
// 13: ~a | ~b | c | ~d
// 14: ~a | ~b | ~c | d
assign out_pos = (a | b | ~c | ~d) &  // Covers maxterms for 0, 1, 4, 5, 6
                 (~a | ~b | c | d);   // Covers maxterms for 9, 10, 13, 14

endmodule