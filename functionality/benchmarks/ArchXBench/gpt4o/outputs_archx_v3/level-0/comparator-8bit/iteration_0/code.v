// Step 1: Define the 4-bit comparator module
module comparator_4bit(
    input [3:0] a, 
    input [3:0] b, 
    output gt, 
    output eq, 
    output lt
);

    // Compare two 4-bit inputs
    assign gt = (a > b);
    assign eq = (a == b);
    assign lt = (a < b);

endmodule

// Step 2: Design the 8-bit comparator module
module comparator_8bit(
    input [7:0] a, 
    input [7:0] b, 
    output gt, 
    output eq, 
    output lt
);

    // Step 3: Compare the upper 4 bits of the inputs
    wire gt_upper, eq_upper, lt_upper;
    comparator_4bit upper_bits(
        .a(a[7:4]), 
        .b(b[7:4]), 
        .gt(gt_upper), 
        .eq(eq_upper), 
        .lt(lt_upper)
    );

    // Step 4: Compare the lower 4 bits of the inputs (if necessary)
    wire gt_lower, eq_lower, lt_lower;
    comparator_4bit lower_bits(
        .a(a[3:0]), 
        .b(b[3:0]), 
        .gt(gt_lower), 
        .eq(eq_lower), 
        .lt(lt_lower)
    );

    // Step 5: Combine the results and ensure mutual exclusivity
    assign gt = (gt_upper) || (eq_upper && gt_lower);
    assign eq = (eq_upper && eq_lower);
    assign lt = (lt_upper) || (eq_upper && lt_lower);

endmodule