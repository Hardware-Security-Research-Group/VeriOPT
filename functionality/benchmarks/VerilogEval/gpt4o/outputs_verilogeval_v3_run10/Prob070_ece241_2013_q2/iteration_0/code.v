module TopModule (
    input  a,
    input  b,
    input  c,
    input  d,
    output out_sop,
    output out_pos
);

    // Step 2: Generate Minimum SOP Form for out_sop
    // out_sop is logic-1 for numbers 2, 7, and 15.
    // Minterms: 2 (0010), 7 (0111), 15 (1111)
    assign out_sop = (~a & ~b & c & ~d) | // Minterm for 2
                     (~a & b & c & d)   | // Minterm for 7
                     (a & b & c & d);     // Minterm for 15

    // Step 3: Generate Minimum POS Form for out_pos
    // out_pos is logic-0 for numbers 0, 1, 4, 5, 6, 9, 10, 13, 14.
    // Maxterms: 0 (0000), 1 (0001), 4 (0100), 5 (0101),
    //           6 (0110), 9 (1001), 10 (1010), 13 (1101), 14 (1110)
    assign out_pos = (a | b | ~c | d) &   // Maxterm for 0
                     (a | b | ~c | ~d) &  // Maxterm for 1
                     (a | ~b | c | d) &   // Maxterm for 4
                     (a | ~b | c | ~d) &  // Maxterm for 5
                     (a | ~b | ~c | d) &  // Maxterm for 6
                     (~a | b | c | ~d) &  // Maxterm for 9
                     (~a | b | ~c | d) &  // Maxterm for 10
                     (~a | ~b | c | ~d) & // Maxterm for 13
                     (~a | ~b | ~c | d);  // Maxterm for 14

endmodule