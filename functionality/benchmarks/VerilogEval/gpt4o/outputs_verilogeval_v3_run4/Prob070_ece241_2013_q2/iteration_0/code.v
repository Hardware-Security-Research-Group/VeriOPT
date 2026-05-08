module TopModule (
    input a,
    input b,
    input c,
    input d,
    output out_sop,
    output out_pos
);

    // Step 2: Implement the SOP Logic for `out_sop`
    // Minterms for SOP: 2 (0010), 7 (0111), 15 (1111)
    // SOP Expression: (~a & ~b & c & d) | (~a & b & c & d) | (a & b & c & d)
    assign out_sop = (~a & ~b & c & d) | (~a & b & c & d) | (a & b & c & d);

    // Step 3: Implement the POS Logic for `out_pos`
    // Maxterms for POS: 0 (0000), 1 (0001), 4 (0100), 5 (0101), 6 (0110), 
    // 9 (1001), 10 (1010), 13 (1101), 14 (1110)
    // POS Expression: (a | ~b | ~c | ~d) & (~a | b | c | ~d) & (~a | ~b | c | d) & (~a | ~b | ~c | ~d)
    assign out_pos = (a | ~b | ~c | ~d) & (~a | b | c | ~d) & (~a | ~b | c | d) & (~a | ~b | ~c | ~d);

endmodule