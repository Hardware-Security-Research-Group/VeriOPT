module TopModule(
    input a,
    input b,
    input c,
    input d,
    output out
);

    // Step 1: Identify Minterms
    // Minterms for which the output is 1 based on the Karnaugh map:
    // M0 (cd=00, ab=00), M1 (cd=00, ab=01), M3 (cd=00, ab=10),
    // M4 (cd=01, ab=00), M7 (cd=01, ab=10), M9 (cd=11, ab=01),
    // M10 (cd=11, ab=11), M11 (cd=11, ab=10), M12 (cd=10, ab=00),
    // M13 (cd=10, ab=01)

    // Step 2: Simplify Boolean Expression
    // Using Karnaugh map simplification techniques, the simplified expression is:
    // out = (~c & ~d) | (~c & a) | (b & d) | (c & d)

    // Step 3: Write Boolean Expression
    // Implement the simplified logical expression

    // Step 4: Declare Module
    // Already declared above with inputs a, b, c, d and output out

    // Step 5: Implement Logic
    assign out = (~c & ~d) | (~c & a) | (b & d) | (c & d);

    // Step 6: Verification
    // Ensure the logic matches the Karnaugh map

endmodule