// 4-bit Comparator Module
module comparator_4bit(
    input [3:0] a,     // First 4-bit input
    input [3:0] b,     // Second 4-bit input
    output gt,         // '1' if a > b
    output eq,         // '1' if a == b
    output lt          // '1' if a < b
);

    // Combinational logic to compare the two 4-bit numbers
    assign gt = (a > b);
    assign eq = (a == b);
    assign lt = (a < b);

endmodule

// 8-bit Comparator Module
module comparator_8bit(
    input [7:0] a,     // First 8-bit input
    input [7:0] b,     // Second 8-bit input
    output gt,         // '1' if a > b
    output eq,         // '1' if a == b
    output lt          // '1' if a < b
);

    // Intermediate signals for the upper and lower 4-bit comparisons
    wire gt_upper, eq_upper, lt_upper;
    wire gt_lower, eq_lower, lt_lower;

    // Step 1: Instantiate the first 4-bit comparator for the upper 4 bits
    comparator_4bit upper_comparator (
        .a(a[7:4]),
        .b(b[7:4]),
        .gt(gt_upper),
        .eq(eq_upper),
        .lt(lt_upper)
    );

    // Step 2: Instantiate the second 4-bit comparator for the lower 4 bits
    comparator_4bit lower_comparator (
        .a(a[3:0]),
        .b(b[3:0]),
        .gt(gt_lower),
        .eq(eq_lower),
        .lt(lt_lower)
    );

    // Step 3: Combinational logic for 8-bit comparison
    assign gt = gt_upper | (eq_upper & gt_lower);
    assign eq = eq_upper & eq_lower;
    assign lt = lt_upper | (eq_upper & lt_lower);

    // Ensure outputs are mutually exclusive
    // Only one of gt, eq, or lt should be '1' at any given time

endmodule