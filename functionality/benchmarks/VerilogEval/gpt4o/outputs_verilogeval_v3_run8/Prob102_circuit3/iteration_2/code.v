module TopModule(
    input a,
    input b,
    input c,
    input d,
    output q
);

    // Fix: Corrected logic expression to accurately match the conditions from the truth table
    // The new expression covers all necessary conditions where q should be 1
    // q = (b AND (c OR d)) OR (a AND b)

    assign q = (b & (c | d)) | (a & b);

endmodule