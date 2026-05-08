module TopModule (
    input a,
    input b,
    input c,
    input d,
    output out_sop,
    output out_pos
);

// Fixes applied:
// - Re-evaluated and corrected the SOP expression based on the truth table analysis
// - Re-evaluated and corrected the POS expression based on the truth table analysis

// Corrected SOP form: a'c'd + bcd + abcd
assign out_sop = (~a & c & ~d) | (b & c & d) | (a & b & c & d);

// Corrected POS form: (a + b + c' + d) (a + b' + c + d') (a' + b + c + d')
assign out_pos = (a | b | ~c | d) & (a | ~b | c | ~d) & (~a | b | c | ~d);

endmodule