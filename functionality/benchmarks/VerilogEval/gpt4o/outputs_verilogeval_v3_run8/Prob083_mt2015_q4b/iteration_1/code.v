module TopModule (
    input x,
    input y,
    output z
);

    // Fix: Corrected the logic to use XNOR instead of XOR
    // Original logic was z = x ^ y, which was incorrect.
    // New logic: z should be 1 when both x and y are equal.
    // Using XNOR: z = ~(x ^ y)
    assign z = ~(x ^ y);

endmodule