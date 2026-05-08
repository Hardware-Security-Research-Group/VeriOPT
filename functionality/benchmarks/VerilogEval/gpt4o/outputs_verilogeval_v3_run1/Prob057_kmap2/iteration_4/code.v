module TopModule(
    input a,
    input b,
    input c,
    input d,
    output out
);

    // Corrected simplified expression derived from Karnaugh map
    // The previous expression was incorrect. We have now corrected it based on another evaluation.
    // Correct expression: out = c'd' + a'b' + a'd' + bd

    // Implementing the corrected expression in Verilog
    assign out = (~c & ~d) |  // Covers the group where c and d are 0
                 (~a & ~b) |  // Covers the group where a and b are 0
                 (~a & ~d) |  // Covers the group where a is 0 and d is 0
                 (b & d);     // Covers the group where b and d are 1

endmodule