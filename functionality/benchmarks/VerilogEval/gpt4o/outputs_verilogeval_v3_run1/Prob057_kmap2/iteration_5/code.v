module TopModule(
    input a,
    input b,
    input c,
    input d,
    output out
);

    // Corrected simplified expression derived from Karnaugh map
    // The previous expression was incorrect. We have now corrected it based on another evaluation.
    // Correct expression: out = a'c'd' + b'c'd + a'bd + bcd'

    // Implementing the corrected expression in Verilog
    assign out = (~a & ~c & ~d) |  // Covers the group where a, c, and d are 0
                 (~b & ~c & d) |  // Covers the group where b, c are 0 and d is 1
                 (~a & b & d) |   // Covers the group where a is 0, b, d are 1
                 (b & c & ~d);    // Covers the group where b, c are 1 and d is 0

endmodule