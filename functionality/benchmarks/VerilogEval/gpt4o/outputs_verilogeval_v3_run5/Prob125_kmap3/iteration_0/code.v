module TopModule(
    input a,
    input b,
    input c,
    input d,
    output out
);

    // Step 2: Implementing logic based on simplified Karnaugh map expression
    // Simplified Boolean expression from planner: out = (a & b) | (~a & b & c)
    assign out = (a & b) | (~a & b & c);

endmodule