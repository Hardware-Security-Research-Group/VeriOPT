module TopModule (
    input x,    // Input signal x
    input y,    // Input signal y
    output z    // Output signal z
);

    // Step 2: Implement the logic
    // The logic is derived from the waveform:
    // z = (~x & ~y) | (x & y)
    // This logic ensures:
    // - z is 1 when both x and y are 0.
    // - z is 0 when x is 1 and y is 0.
    // - z is 0 when x is 0 and y is 1.
    // - z is 1 when both x and y are 1.
    assign z = (~x & ~y) | (x & y);

endmodule