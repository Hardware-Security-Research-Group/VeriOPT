module TopModule (
    input        sel,
    input  [7:0] a,
    input  [7:0] b,
    output       out  // Change output to a single-bit to align with the original problem statement
);

    // Correct Logic Implementation
    // Select the least significant bit (LSB) from the chosen input based on `sel`
    assign out = sel ? b[0] : a[0];  // Select LSB from either `a` or `b` based on `sel`

    // Explanation:
    // - When `sel` is 0, `out` is assigned to `a[0]` (LSB of `a`).
    // - When `sel` is 1, `out` is assigned to `b[0]` (LSB of `b`).

endmodule