module TopModule (
    input a,
    input b,
    input c,
    input d,
    output out_sop,
    output out_pos
);

// Corrected SOP logic implementation
// Minterm for 2: ~a & ~b & c & ~d
// Minterm for 7 and 15: ~a & b & c
// Added parentheses to ensure proper logical grouping and precedence
assign out_sop = ((~a & ~b & c & ~d) | (~a & b & c));

// Corrected POS logic implementation
// Maxterm for 0, 1, 4, 5, 6: a | b | ~c | ~d
// Maxterm for 9, 10, 13, 14: ~a | ~b | c | d
// Added parentheses to ensure proper logical grouping and precedence
assign out_pos = ((a | b | ~c | ~d) & (~a | ~b | c | d));

endmodule