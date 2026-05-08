module TopModule(
    input a,
    input b,
    input c,
    input d,
    output out
);

    // Revised simplified expression derived from Karnaugh map
    // Previously, the expression was incorrect. We have now corrected it based on re-evaluation.
    // Correct expression: out = c'd' + c'd + a'c + bd

    // Implementing the corrected expression in Verilog
    assign out = (~c & ~d) |  // Covers group where cd = 00
                 (~c & d) |   // Covers group where cd = 01
                 (~a & c) |   // Covers group where a = 0 and c = 1
                 (b & d);     // Covers group where b = 1 and d = 1

endmodule