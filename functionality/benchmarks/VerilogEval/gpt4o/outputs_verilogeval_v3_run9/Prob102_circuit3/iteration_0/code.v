module TopModule (
    input a,    // Input a
    input b,    // Input b
    input c,    // Input c
    input d,    // Input d
    output q    // Output q
);

    // Implement the logic for output q based on the analysis
    // Step 1: Check the condition when a = 0, b = 1, and (c = 1 or d = 1)
    // This is represented by (~a & b & (c | d))
    // Step 2: Check the condition when a = 1 and d = 1
    // This is represented by (a & d)
    // Step 3: Combine these conditions using OR to determine q
    assign q = (~a & b & (c | d)) | (a & d);

endmodule