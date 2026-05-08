module TopModule(
    input a,
    input b,
    input c,
    input d,
    output out
);

    // Corrected simplified expression derived from Karnaugh map
    // The previous expression was incorrect. We have now corrected it based on another evaluation.
    // Correct expression: out = c'd' + a'd + bc + ac'

    // Implementing the corrected expression in Verilog
    assign out = (~c & ~d) |  // Covers the group where both c and d are 0
                 (~a & d) |   // Covers the group where a is 0 and d is 1
                 (b & c) |    // Covers the group where both b and c are 1
                 (a & ~c);    // Covers the group where a is 1 and c is 0

endmodule