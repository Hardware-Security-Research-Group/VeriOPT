module TopModule(
    input a,
    input b,
    input c,
    input d,
    output out_sop,
    output out_pos
);

// Fix: Re-evaluate and optimize SOP Expression using don't-care conditions
// Minterms for logic-1: 2 (0010), 7 (0111), 15 (1111)
// Utilize don't-care conditions (3, 8, 11, 12) for optimal simplification
assign out_sop = (~a & c & ~d) |  // Simplified using don't-care conditions
                 (b & c & d);     // Simplified using don't-care conditions

// Fix: Re-evaluate and optimize POS Expression using don't-care conditions
// Maxterms for logic-0: 0 (0000), 1 (0001), 4 (0100), 5 (0101), 6 (0110), 9 (1001), 10 (1010), 13 (1101), 14 (1110)
// Utilize don't-care conditions (3, 8, 11, 12) for optimal simplification
assign out_pos = (a | b | ~c) &     // Minimized expression
                 (a | ~b | d) &     // Minimized expression
                 (~a | b | c);      // Minimized expression

endmodule