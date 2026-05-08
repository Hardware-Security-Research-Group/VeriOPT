module TopModule(
    input a,
    input b,
    input c,
    input d,
    output q
);

    // Fix: Revised logic expression to cover all conditions from the truth table
    // The original expression didn't account for the condition where q should be 1 when b=1, c=0, d=0
    // Added the condition (b & ~c & ~d) to handle this case 

    assign q = (b & d) | (c & d) | (a & b) | (b & ~c & ~d);

endmodule