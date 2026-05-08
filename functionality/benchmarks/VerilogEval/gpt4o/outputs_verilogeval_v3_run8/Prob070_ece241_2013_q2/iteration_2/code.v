module TopModule(
    input a,
    input b,
    input c,
    input d,
    output out_sop,
    output out_pos
);

    // Re-evaluated and optimized SOP Logic: Covers only the conditions for outputting logic-1
    // SOP: out_sop = (a'b'cd') + (a'bcd) + (abcd)
    assign out_sop = (~a & ~b & c & ~d) |  // Minterm for 2 (0010)
                     (~a & b & c & d) |   // Minterm for 7 (0111)
                     (a & b & c & d);     // Minterm for 15 (1111)

    // Re-evaluated and optimized POS Logic: Covers only the conditions for outputting logic-0
    // POS: out_pos = (a+b+c+d)(a+b+c'+d)(a'+b+c'+d')(a'+b'+c'+d')(a+b+c'+d')(a+b'+c'+d)(a'+b+c'+d)(a'+b+c+d')(a'+b'+c+d)
    assign out_pos = (a | b | c | d) &     // Maxterm for 0 (0000)
                     (a | b | ~c | d) &    // Maxterm for 1 (0001)
                     (~a | b | c | d) &    // Maxterm for 4 (0100)
                     (~a | b | ~c | ~d) &  // Maxterm for 5 (0101)
                     (~a | b | ~c | d) &   // Maxterm for 6 (0110)
                     (a | ~b | c | ~d) &   // Maxterm for 9 (1001)
                     (a | ~b | ~c | d) &   // Maxterm for 10 (1010)
                     (~a | ~b | c | ~d) &  // Maxterm for 13 (1101)
                     (~a | ~b | ~c | d);   // Maxterm for 14 (1110)

endmodule