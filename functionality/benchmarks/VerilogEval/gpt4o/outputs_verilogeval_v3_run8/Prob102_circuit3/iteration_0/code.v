module TopModule(
    input a,
    input b,
    input c,
    input d,
    output q
);

    // Step 1: Implement the logical expression for q
    // q = (b AND d) OR (c AND d) OR (a AND b)

    assign q = (b & d) | (c & d) | (a & b);

endmodule