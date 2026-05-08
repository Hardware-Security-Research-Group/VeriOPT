module TopModule(
    input a,
    input b,
    input c,
    input d,
    output out_sop,
    output out_pos
);

// Fix: Further optimize SOP Expression using don't-care conditions
// Minterms for logic-1: 2 (0010), 7 (0111), 15 (1111)
// Utilize don't-care conditions (3, 8, 11, 12) for optimal simplification
assign out_sop = (~a & c & ~d) |  // Simplifies 2 and includes don't-cares
                 (b & c & d);     // Simplifies 7, 15 and includes don't-cares

// Fix: Further optimize POS Expression using don't-care conditions
// Maxterms for logic-0: 0 (0000), 1 (0001), 4 (0100), 5 (0101), 6 (0110), 9 (1001), 10 (1010), 13 (1101), 14 (1110)
// Utilize don't-care conditions (3, 8, 11, 12) for optimal simplification
assign out_pos = (a | b | ~c) &     // Combines 0, 1, 9, 10
                 (a | ~b | d) &     // Combines 4, 5, 6, 14
                 (~a | b | c);      // Combines 13

endmodule