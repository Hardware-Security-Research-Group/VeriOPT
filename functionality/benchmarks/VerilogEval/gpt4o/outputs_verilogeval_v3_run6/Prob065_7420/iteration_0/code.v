module TopModule (
    input p1a,
    input p1b,
    input p1c,
    input p1d,
    input p2a,
    input p2b,
    input p2c,
    input p2d,
    output p1y,
    output p2y
);

    // Step 2: Implement the first 4-input NAND gate
    // The NAND gate produces a low output (0) only when all inputs are high (1).
    // Otherwise, it produces a high output (1).
    assign p1y = ~(p1a & p1b & p1c & p1d);

    // Step 2: Implement the second 4-input NAND gate
    // Similarly, the second NAND gate produces a low output (0) only when all inputs are high (1).
    // Otherwise, it produces a high output (1).
    assign p2y = ~(p2a & p2b & p2c & p2d);

endmodule