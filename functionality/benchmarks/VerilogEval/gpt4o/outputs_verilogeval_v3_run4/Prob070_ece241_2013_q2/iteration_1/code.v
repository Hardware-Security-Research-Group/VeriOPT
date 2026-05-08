module TopModule (
    input a,
    input b,
    input c,
    input d,
    output out_sop,
    output out_pos
);

    // Fix: Recalculate the minimal SOP expression
    // Original SOP expression was not handling all cases correctly
    // New SOP Expression: (b & d) | (c & d)
    assign out_sop = (b & d) | (c & d);

    // Fix: Recalculate the minimal POS expression
    // Original POS expression was not handling all cases correctly
    // New POS Expression: (a | c | ~d) & (~a | ~b | d)
    assign out_pos = (a | c | ~d) & (~a | ~b | d);

endmodule