module TopModule(
    input a,
    input b,
    input c,
    input d,
    output q
);

    // Step 2: Implement the logic for q based on waveform analysis
    // The output q is 1 when:
    // - (b AND d) is true
    // - OR (b AND c) is true
    // - OR (a AND d) is true
    // - OR (a AND c) is true

    // The logic expression for q is derived from the above conditions:
    assign q = (b & d) | (b & c) | (a & d) | (a & c);

endmodule