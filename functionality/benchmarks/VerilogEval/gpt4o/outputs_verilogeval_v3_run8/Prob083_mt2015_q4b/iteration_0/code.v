module TopModule (
    input x,
    input y,
    output z
);

    // Step 2a: Implement the XOR logic for z
    // z is 1 if both x and y are either 0 or 1, otherwise z is 0.
    // This is equivalent to x XOR y.
    assign z = x ^ y;

endmodule