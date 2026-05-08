module TopModule(
    input a,
    input b,
    input c,
    input d,
    output q
);

    // Fix: Refined logic expression to cover all conditions based on the truth table
    // Added condition (a & ~b & ~c & ~d) to ensure q = 1 when a=1, b=0, c=0, d=0
    // q = (b AND d) OR (c AND d) OR (a AND b) OR (a AND c) OR (a AND ~b AND ~c AND ~d)

    assign q = (b & d) | (c & d) | (a & b) | (a & c) | (a & ~b & ~c & ~d);

endmodule