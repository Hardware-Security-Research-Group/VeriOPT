module TopModule (
    input a,
    input b,
    input c,
    input d,
    output out_sop,
    output out_pos
);

    // Step: Corrected SOP (Sum-of-Products) form
    // Minterms for logic-1: 2 (0010), 7 (0111), 15 (1111)
    // Fix: Simplified logic using boolean algebra
    assign out_sop = (~a & ~b & c & ~d) |  // Minterm for 2 (0010)
                     (~a & b & c)        |  // Simplified minterm for 7 (0111)
                     (a & b & c & d);     // Minterm for 15 (1111)

    // Step: Corrected POS (Product-of-Sums) form
    // Maxterms for logic-0: 0 (0000), 1 (0001), 4 (0100), 5 (0101), 6 (0110),
    //                       9 (1001), 10 (1010), 13 (1101), 14 (1110)
    // Fix: Simplified logic using boolean algebra
    assign out_pos = (a | b | ~c | d) &  // Maxterm for 0 (0000)
                     (a | b | c | ~d) &  // Maxterm for 1 (0001)
                     (~a | b | ~c | ~d); // Simplified maxterm for multiple cases

endmodule