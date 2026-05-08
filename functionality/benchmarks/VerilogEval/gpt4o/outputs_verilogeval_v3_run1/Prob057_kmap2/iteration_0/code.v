module TopModule(
    input a,
    input b,
    input c,
    input d,
    output out
);

    // Step 1 and 2: Analyze the Karnaugh Map and derive the simplified Boolean expression
    // The simplified expression derived is: out = d' + c'd + ab + a'c'd'

    // Step 3: Implement the Simplified Expression in Verilog
    assign out = (~d) | (c & d) | (a & b) | (~a & ~c & ~d);

    // Explanation of the logic implementation:
    // - (~d) is true when d is 0, covering the group with d' when c is 0
    // - (c & d) is true when c is 1 and d is 1, covering the group with c'd
    // - (a & b) is true when a is 1 and b is 1, covering the group with ab
    // - (~a & ~c & ~d) is true when a, c, and d are 0, covering the group with a'c'd'

endmodule