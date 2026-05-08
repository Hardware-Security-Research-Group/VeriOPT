// Step 1: Define the 4-bit comparator module
module comparator_4bit(
    input [3:0] a,
    input [3:0] b,
    output gt,
    output eq,
    output lt
);
    // Implement the logic for the 4-bit comparator using combinational logic
    assign gt = (a > b);
    assign eq = (a == b);
    assign lt = (a < b);
endmodule

// Step 2: Define the 8-bit comparator module
module comparator_8bit(
    input [7:0] a,
    input [7:0] b,
    output gt,
    output eq,
    output lt
);
    // Instantiate two instances of the comparator_4bit module
    comparator_4bit comparator_4bit_msbs(
        .a(a[7:4]),  // Upper 4 bits (MSBs) of a
        .b(b[7:4]),  // Upper 4 bits (MSBs) of b
        .gt(gt_msbs),  // Greater than output for MSBs
        .eq(eq_msbs),  // Equal output for MSBs
        .lt(lt_msbs)   // Less than output for MSBs
    );
    comparator_4bit comparator_4bit_lsbs(
        .a(a[3:0]),  // Lower 4 bits (LSBs) of a
        .b(b[3:0]),  // Lower 4 bits (LSBs) of b
        .gt(gt_lsbs),  // Greater than output for LSBs
        .eq(eq_lsbs),  // Equal output for LSBs
        .lt(lt_lsbs)   // Less than output for LSBs
    );
    wire gt_msbs, eq_msbs, lt_msbs;  // Outputs for MSBs comparison
    wire gt_lsbs, eq_lsbs, lt_lsbs;  // Outputs for LSBs comparison

    // Step 3: Implement the comparison logic
    // Compare the upper 4 bits (MSBs) of a and b
    // If MSBs are unequal, use the result directly
    // If MSBs are equal, compare the lower 4 bits (LSBs) of a and b
    assign gt = (gt_msbs) || (eq_msbs && gt_lsbs);
    assign eq = (eq_msbs && eq_lsbs);
    assign lt = (lt_msbs) || (eq_msbs && lt_lsbs);

    // Step 4: Ensure mutually exclusive outputs
    // Use combinational logic to combine the results from MSBs and LSBs comparisons
    // to produce the final output
    // No additional logic needed, as assign statements already ensure mutual exclusivity

    // Step 5: Assign the outputs
    // Already done in the assign statements above
endmodule