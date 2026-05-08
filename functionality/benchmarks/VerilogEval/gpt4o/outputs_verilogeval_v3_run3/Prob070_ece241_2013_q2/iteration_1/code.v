module TopModule (
    input a,
    input b,
    input c,
    input d,
    output out_sop,
    output out_pos
);

// Fixes applied:
// - Corrected SOP expression based on the truth table analysis
// - Corrected POS expression based on the truth table analysis

// Corrected SOP form: a'b'cd + a'bc'd + abcd
assign out_sop = (~a & ~b & c & d) | (~a & b & ~c & d) | (a & b & c & d);

// Corrected POS form: (a + b + c' + d')(a' + b + c' + d)(a' + b' + c + d)
assign out_pos = (a | b | ~c | ~d) & (~a | b | ~c | d) & (~a | ~b | c | d);

endmodule