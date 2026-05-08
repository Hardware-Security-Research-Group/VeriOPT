module TopModule(
    input a,
    input b,
    input c,
    input d,
    output out
);

    // Correct implementation based on the Karnaugh map
    // Fix: Updated the logic to match the correct minterms derived from the Karnaugh map
    // This should accurately represent the truth table from the Karnaugh map
    assign out = (~a & b & ~c & ~d) |  // Minterm for ab=01, cd=00
                 (a & ~b & ~c & ~d) |  // Minterm for ab=10, cd=00
                 (~a & ~b & c & ~d) |  // Minterm for ab=00, cd=01
                 (a & b & c & ~d) |    // Minterm for ab=11, cd=01
                 (~a & b & c & d) |    // Minterm for ab=01, cd=11
                 (a & ~b & c & d) |    // Minterm for ab=10, cd=11
                 (~a & ~b & ~c & d) |  // Minterm for ab=00, cd=10
                 (a & b & ~c & d);     // Minterm for ab=11, cd=10

endmodule