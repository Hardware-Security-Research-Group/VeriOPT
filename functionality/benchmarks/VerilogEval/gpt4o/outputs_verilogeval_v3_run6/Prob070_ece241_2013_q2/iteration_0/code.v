module TopModule (
    input a,
    input b,
    input c,
    input d,
    output out_sop,
    output out_pos
);

    // Step 3: Implement Sum-of-Products (SOP)
    // Logic for numbers 2, 7, and 15 to generate logic-1
    // out_sop = (~a & ~b & c & ~d) | (~a & b & c & d) | (a & b & c & d)
    assign out_sop = (~a & ~b & c & ~d) | (~a & b & c & d) | (a & b & c & d);

    // Step 4: Implement Product-of-Sums (POS)
    // Logic for generating logic-0 for numbers 0, 1, 4, 5, 6, 9, 10, 13, and 14
    // out_pos = (a | b | ~c | d) & (a | ~b | ~c | ~d) & (~a | b | c | ~d)
    assign out_pos = (a | b | ~c | d) & (a | ~b | ~c | ~d) & (~a | b | c | ~d);

endmodule