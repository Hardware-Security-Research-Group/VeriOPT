module TopModule (
    input        sel,
    input  [7:0] a,
    input  [7:0] b,
    output [7:0] out  // Ensure output is 8-bit wide, aligning with inputs a and b
);

    // Re-implement MUX logic using the ternary operator
    // This ensures clear and concise selection between inputs `a` and `b` based on `sel`
    assign out = sel ? b : a;  // Use ternary operator for proper 2-to-1 mux behavior

    // Explanation:
    // - When `sel` is 0, `out` should be assigned to `a`.
    // - When `sel` is 1, `out` should be assigned to `b`.

endmodule