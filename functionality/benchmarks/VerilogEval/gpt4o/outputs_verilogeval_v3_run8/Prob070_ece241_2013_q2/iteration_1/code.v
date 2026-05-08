module TopModule(
    input a,
    input b,
    input c,
    input d,
    output out_sop,
    output out_pos
);

    // Fixing SOP Logic: Ensure it covers exactly the conditions for logic-1
    // SOP: out_sop = (a'b'cd') + (a'bcd) + (abcd)
    assign out_sop = (~a & ~b & c & ~d) |  // Corrected minterm for 2 (0010)
                     (~a & b & c & d) |   // Corrected minterm for 7 (0111)
                     (a & b & c & d);     // Corrected minterm for 15 (1111)

    // Fixing POS Logic: Ensure it covers exactly the conditions for logic-0
    // POS: out_pos = (a+b+c+d)(a+b+c'+d)(a'+b+c+d)(a'+b'+c'+d')(a+b+c'+d')(a+b'+c'+d)(a'+b+c'+d)(a'+b+c+d')(a'+b'+c+d)
    assign out_pos = (a | b | c | d) &     // Corrected maxterm for 0 (0000)
                     (a | b | ~c | d) &    // Corrected maxterm for 1 (0001)
                     (~a | ~b | c | d) &   // Corrected maxterm for 4 (0100)
                     (~a | ~b | ~c | ~d) & // Corrected maxterm for 5 (0101)
                     (a | b | ~c | ~d) &   // Corrected maxterm for 6 (0110)
                     (a | ~b | c | ~d) &   // Corrected maxterm for 9 (1001)
                     (~a | b | c | ~d) &   // Corrected maxterm for 10 (1010)
                     (~a | b | ~c | d) &   // Corrected maxterm for 13 (1101)
                     (~a | ~b | ~c | d);   // Corrected maxterm for 14 (1110)

endmodule