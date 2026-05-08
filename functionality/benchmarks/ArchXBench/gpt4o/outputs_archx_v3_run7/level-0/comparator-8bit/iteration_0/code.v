// 4-bit Comparator Module
module comparator_4bit(
    input [3:0] a,
    input [3:0] b,
    output gt,
    output eq,
    output lt
);

    // Compare a and b
    assign gt = (a > b);
    assign eq = (a == b);
    assign lt = (a < b);

endmodule

// 8-bit Comparator Module
module comparator_8bit(
    input [7:0] a,
    input [7:0] b,
    output gt,
    output eq,
    output lt
);

    // Step 2: Declare internal signals
    wire upper_gt, upper_eq, upper_lt;
    wire lower_gt, lower_eq, lower_lt;

    // Step 3: Instantiate 4-bit comparators
    // Compare the upper 4 bits
    comparator_4bit upper_comparator(
        .a(a[7:4]),
        .b(b[7:4]),
        .gt(upper_gt),
        .eq(upper_eq),
        .lt(upper_lt)
    );

    // Compare the lower 4 bits
    comparator_4bit lower_comparator(
        .a(a[3:0]),
        .b(b[3:0]),
        .gt(lower_gt),
        .eq(lower_eq),
        .lt(lower_lt)
    );

    // Step 7: Determine final outputs
    assign gt = upper_gt || (upper_eq && lower_gt); // Greater than
    assign eq = upper_eq && lower_eq;               // Equal
    assign lt = upper_lt || (upper_eq && lower_lt); // Less than

endmodule