module TopModule (
    input a,
    input b,
    input c,
    input d,
    output out_sop,
    output out_pos
);

// Re-evaluate the SOP and POS expressions using Karnaugh Maps
// Minimized expressions considering "don't care" conditions (3, 8, 11, 12)

// Implement the corrected SOP logic
// Original SOP logic was: (~a & ~b & c & ~d) | (~a & b & c & d) | (a & b & c & d)
// Corrected SOP logic after minimization
assign out_sop = (~a & ~b & c & ~d) |  // Minterm for 2
                 (~a & b & c)     |  // Simplified for Minterm 7 and 15

// Implement the corrected POS logic
// Original POS logic was: (a | b | c | d) & (a | b | c | ~d) & (a | ~b | c | d) & (a | ~b | c | ~d) & (a | ~b | ~c | d) & (~a | b | c | ~d) & (~a | b | ~c | d) & (~a | ~b | c | ~d) & (~a | ~b | ~c | d)
// Corrected POS logic after minimization
assign out_pos = (a | b | ~c | ~d) &  // Covers Maxterms for 0, 1, 4, 5, 6
                 (~a | ~b | c | d);   // Covers Maxterms for 9, 10, 13, 14

endmodule