module TopModule(
    input a,
    input b,
    input c,
    input d,
    output q
);

    // Fix: Corrected logic expression to accurately match the conditions from the truth table
    // Added the condition (a & c) to ensure q = 1 when a=1 and c=1
    // q = (b AND d) OR (c AND d) OR (a AND b) OR (a AND c)

    assign q = (b & d) | (c & d) | (a & b) | (a & c);

endmodule