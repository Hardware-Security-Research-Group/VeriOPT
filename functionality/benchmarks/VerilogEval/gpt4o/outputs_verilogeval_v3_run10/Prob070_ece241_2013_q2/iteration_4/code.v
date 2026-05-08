module TopModule (
    input  a,
    input  b,
    input  c,
    input  d,
    output out_sop,
    output out_pos
);

    // Re-evaluated and refined SOP expression
    // Minterms for logic-1: 2 (0010), 7 (0111), 15 (1111)
    // Fix: Ensure the SOP expression is correctly simplified
    assign out_sop = (~a & ~b & c & ~d) |  // Minterm for 2
                     (~a & b & c & d)   |  // Minterm for 7
                     (a & b & c & d);      // Minterm for 15

    // Re-evaluated and refined POS expression
    // Maxterms for logic-0: 0 (0000), 1 (0001), 4 (0100), 5 (0101),
    // 6 (0110), 9 (1001), 10 (1010), 13 (1101), 14 (1110)
    // Fix: Ensure the POS expression is correctly simplified
    assign out_pos = (a | b | ~c | ~d) &  // Maxterm for 0 and 1
                     (a | ~b | c | d) &   // Maxterm for 4
                     (a | ~b | c | ~d) &  // Maxterm for 5
                     (a | ~b | ~c | d) &  // Maxterm for 6
                     (~a | b | c | ~d) &  // Maxterm for 9
                     (~a | b | ~c | d) &  // Maxterm for 10
                     (~a | ~b | c | ~d) & // Maxterm for 13
                     (~a | ~b | ~c | d);  // Maxterm for 14

endmodule