module TopModule (
    input  a,
    input  b,
    input  c,
    input  d,
    output out_sop,
    output out_pos
);

    // Implementing the fixes for SOP and POS expressions
    
    // Fix for SOP: Re-evaluating and simplifying the SOP expression
    // Minterms: 2 (0010), 7 (0111), 15 (1111)
    // Simplified SOP: ~a&~b&c&~d | ~a&b&c&d | a&b&c&d
    assign out_sop = (~a & ~b & c & ~d) |  // Minterm for 2
                     (~a & b & c & d)   |  // Minterm for 7
                     (a & b & c & d);      // Minterm for 15

    // Fix for POS: Re-evaluating and simplifying the POS expression
    // Maxterms: 0 (0000), 1 (0001), 4 (0100), 5 (0101), 6 (0110), 9 (1001), 10 (1010), 13 (1101), 14 (1110)
    // Simplified POS: (a | b | ~c | ~d) & (a | ~b | c | d) & (~a | b | c | ~d) & (~a | ~b | c | ~d)
    assign out_pos = (a | b | ~c | ~d) &  // Maxterm for 1
                     (a | ~b | c | d) &   // Maxterm for 4
                     (~a | b | c | ~d) &  // Maxterm for 9
                     (~a | ~b | c | ~d);  // Maxterm for 13

endmodule