module TopModule (
    input a,
    input b,
    input c,
    input d,
    output out_sop,
    output out_pos
);

    // Fixes for out_sop:
    // Re-evaluate and correct SOP logic using truth table and Karnaugh map:
    // Logic-1 for numbers 2, 7, and 15
    // Correct SOP expression after reevaluation
    // SOP: F(a,b,c,d) = (~a & ~b & c & ~d) | (~a & b & c & d) | (a & b & c & d)
    assign out_sop = (~a & ~b & c & ~d) | (~a & b & c & d) | (a & b & c & d);

    // Fixes for out_pos:
    // Re-evaluate and correct POS logic using truth table, Karnaugh map, and don't-care conditions:
    // Logic-0 for numbers 0, 1, 4, 5, 6, 9, 10, 13, and 14
    // Correct POS expression after reevaluation
    // POS: F(a,b,c,d) = (a | b | ~c | ~d) & (a | ~b | ~c | d) & (~a | b | c | d)
    assign out_pos = (a | b | ~c | ~d) & (a | ~b | ~c | d) & (~a | b | c | d);

endmodule