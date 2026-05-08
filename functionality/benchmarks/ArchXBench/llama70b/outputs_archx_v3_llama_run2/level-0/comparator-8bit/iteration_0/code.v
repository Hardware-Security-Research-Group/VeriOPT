// Define a parameter for the 4-bit comparator module
module comparator_4bit(input [3:0] a, input [3:0] b, output gt, output eq, output lt);
    // Compare 4-bit inputs
    assign gt = (a > b);
    assign eq = (a == b);
    assign lt = (a < b);
endmodule

// Define the 8-bit comparator module
module comparator_8bit(input [7:0] a, input [7:0] b, output gt, output eq, output lt);
    // Step 1: Instantiate 4-bit Comparators
    // Instantiate two instances of the comparator_4bit module: one for MSBs and one for LSBs
    wire msb_gt, msb_eq, msb_lt;
    wire lsb_gt, lsb_eq, lsb_lt;
    comparator_4bit msb_comp(.a(a[7:4]), .b(b[7:4]), .gt(msb_gt), .eq(msb_eq), .lt(msb_lt));
    comparator_4bit lsb_comp(.a(a[3:0]), .b(b[3:0]), .gt(lsb_gt), .eq(lsb_eq), .lt(lsb_lt));

    // Step 2: Compare MSBs
    // If MSBs are unequal, use the result directly
    reg msb_unequal;
    assign msb_unequal = msb_gt || msb_lt;

    // Step 3: Compare LSBs (if MSBs are equal)
    // If MSBs are equal, use the outputs of the LSB comparator_4bit instance
    reg lsb_equal;
    assign lsb_equal = msb_eq && (lsb_gt || lsb_eq || lsb_lt);

    // Step 4: Determine Final Output
    // Use the results of the comparisons to determine the final output values
    assign gt = (msb_gt) || (msb_eq && lsb_gt);
    assign eq = (msb_eq && lsb_eq);
    assign lt = (msb_lt) || (msb_eq && lsb_lt);

    // Step 5: Assign Outputs
    // Assign the final output values to the corresponding output ports
    // No additional code needed, as the outputs are already assigned above
endmodule