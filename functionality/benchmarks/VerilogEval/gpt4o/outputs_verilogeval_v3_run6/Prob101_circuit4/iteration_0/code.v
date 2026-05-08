module TopModule (
    input a,
    input b,
    input c,
    input d,
    output q
);

    // Step 2: Implement the combinational logic
    // The output q is assigned based on the derived logic expression:
    // q = b | (c & ~d)
    assign q = b | (c & ~d);

endmodule