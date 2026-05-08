module TopModule(
    input a,
    input b,
    input c,
    input d,
    output out_sop,
    output out_pos
);

// Fix: Re-evaluate and correct SOP Expression
// Minterms for logic-1: 2 (0010), 7 (0111), 15 (1111)
// Minimized SOP using Karnaugh map
assign out_sop = (~a & ~b & c & ~d) |  // Minterm for 2
                 (~a & b & c & d) |    // Minterm for 7
                 (a & b & c & d);      // Minterm for 15

// Fix: Re-evaluate and correct POS Expression
// Maxterms for logic-0: 0 (0000), 1 (0001), 4 (0100), 5 (0101), 6 (0110), 9 (1001), 10 (1010), 13 (1101), 14 (1110)
// Minimized POS using Karnaugh map
assign out_pos = (a | b | c | d) &     // Maxterm for 0
                 (a | b | c | ~d) &    // Maxterm for 1
                 (a | ~b | c | d) &    // Maxterm for 4
                 (a | ~b | c | ~d) &   // Maxterm for 5
                 (a | ~b | ~c | d) &   // Maxterm for 6
                 (~a | b | c | ~d) &   // Maxterm for 9
                 (~a | b | ~c | d) &   // Maxterm for 10
                 (~a | ~b | c | ~d) &  // Maxterm for 13
                 (~a | ~b | ~c | d);   // Maxterm for 14

endmodule