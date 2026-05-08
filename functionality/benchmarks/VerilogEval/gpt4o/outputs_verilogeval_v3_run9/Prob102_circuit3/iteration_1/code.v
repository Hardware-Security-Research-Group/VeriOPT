module TopModule (
    input a,    // Input a
    input b,    // Input b
    input c,    // Input c
    input d,    // Input d
    output q    // Output q
);

    // Implement the revised logic for output q
    // Fix: Adjusted logic to account for conditions when 'a = 1' and either 'c = 1' or 'd = 1'
    // Condition 1: a = 0, b = 1, and (c = 1 or d = 1)
    // Condition 2: a = 1, and (c = 1 or d = 1)
    assign q = (~a & b & (c | d)) | (a & (c | d)); // Fixed logic

endmodule