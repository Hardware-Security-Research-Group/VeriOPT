module TopModule(
    input a,
    input b,
    input c,
    input d,
    output out_sop,
    output out_pos
);

// Fix: Minimized SOP Expression
// Original SOP included terms for 2, 7, 15 without considering don't-cares.
// Minimized SOP using don't-cares: 3, 8, 11, 12
assign out_sop = b & c & (~a | d); // Minimized expression

// Fix: Minimized POS Expression
// Original POS included terms for 0, 1, 4, 5, 6, 9, 10, 13, 14 without considering don't-cares.
// Minimized POS using don't-cares: 3, 8, 11, 12
assign out_pos = (a | ~b | d) & (~a | b | c); // Minimized expression

endmodule