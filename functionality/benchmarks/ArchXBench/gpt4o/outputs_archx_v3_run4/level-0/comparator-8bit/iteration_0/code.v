// Step 1: Define the 4-bit comparator module
module comparator_4bit(
    input [3:0] a,
    input [3:0] b,
    output gt,
    output eq,
    output lt
);
    // Internal signals for comparison
    wire [3:0] gt_bits, lt_bits, eq_bits;
    
    // Compare each bit starting from MSB to LSB
    assign gt_bits = (a > b) ? 4'b1111 : 4'b0000;
    assign lt_bits = (a < b) ? 4'b1111 : 4'b0000;
    assign eq_bits = (a == b) ? 4'b1111 : 4'b0000;

    // Assign the outputs
    assign gt = |gt_bits; // Set if any gt_bit is 1
    assign lt = |lt_bits; // Set if any lt_bit is 1
    assign eq = &eq_bits; // Set if all eq_bits are 1
endmodule

// Step 3: Define the 8-bit comparator module using two 4-bit comparators
module comparator_8bit(
    input [7:0] a,
    input [7:0] b,
    output gt,
    output eq,
    output lt
);
    // Step 2: Instantiate two 4-bit comparator modules
    wire upper_gt, upper_eq, upper_lt;
    wire lower_gt, lower_eq, lower_lt;

    // Upper 4-bit comparator
    comparator_4bit upper_comparator(
        .a(a[7:4]),
        .b(b[7:4]),
        .gt(upper_gt),
        .eq(upper_eq),
        .lt(upper_lt)
    );

    // Lower 4-bit comparator
    comparator_4bit lower_comparator(
        .a(a[3:0]),
        .b(b[3:0]),
        .gt(lower_gt),
        .eq(lower_eq),
        .lt(lower_lt)
    );

    // Step 4: Combine results from the two 4-bit comparators
    assign gt = upper_gt || (upper_eq && lower_gt); // If upper is greater or upper is equal and lower is greater
    assign lt = upper_lt || (upper_eq && lower_lt); // If upper is less or upper is equal and lower is less
    assign eq = upper_eq && lower_eq;               // If both upper and lower parts are equal

    // Step 5: Ensure mutually exclusive outputs
    // By design, gt, eq, and lt are mutually exclusive
endmodule