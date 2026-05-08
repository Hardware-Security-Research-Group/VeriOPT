module TopModule (
    input a,
    input b,
    input c,
    input d,
    output out_sop,
    output out_pos
);

    // Step 2: Implement SOP (Sum-of-Products) form
    // Minterms are 2 (0010), 7 (0111), and 15 (1111)
    // out_sop = (a'bcd') + (a'bcd) + (abcd)
    assign out_sop = (~a & ~b & c & ~d) |  // Minterm for 2 (0010)
                     (~a & b & c & d)  |  // Minterm for 7 (0111)
                     (a & b & c & d);     // Minterm for 15 (1111)

    // Step 3: Implement POS (Product-of-Sums) form
    // Maxterms are 0 (0000), 1 (0001), 4 (0100), 5 (0101), 6 (0110),
    // 9 (1001), 10 (1010), 13 (1101), 14 (1110)
    // out_pos = (a + b + c' + d) * (a + b + c + d') * (a + b' + c + d) *
    //           (a' + b + c + d') * (a' + b' + c + d)
    assign out_pos = (a | b | ~c | d) &  // Maxterm for 0 (0000)
                     (a | b | c | ~d) &  // Maxterm for 1 (0001)
                     (a | ~b | c | d) &  // Maxterm for 4 (0100)
                     (~a | b | c | ~d) & // Maxterm for 5 (0101)
                     (~a | ~b | c | d);  // Maxterm for 6 (0110)

endmodule