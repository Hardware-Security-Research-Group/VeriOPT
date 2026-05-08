// Define the 4-bit comparator module
module comparator_4bit(input [3:0] a, input [3:0] b, output gt, output eq, output lt);
    // Implementation step 1: Define the 4-bit comparator module
    // Compare two 4-bit numbers
    assign gt = (a > b);
    assign eq = (a == b);
    assign lt = (a < b);
endmodule

// Define the 8-bit comparator module
module comparator_8bit(input [7:0] a, input [7:0] b, output gt, output eq, output lt);
    // Implementation step 2: Define the 8-bit comparator module
    // Instantiate two instances of the comparator_4bit module
    wire msb_gt, msb_eq, msb_lt;
    wire lsb_gt, lsb_eq, lsb_lt;

    // Implementation step 3: Compare the MSBs
    comparator_4bit msb_comp(.a(a[7:4]),.b(b[7:4]),.gt(msb_gt),.eq(msb_eq),.lt(msb_lt));

    // Implementation step 4: Compare the LSBs (if MSBs are equal)
    comparator_4bit lsb_comp(.a(a[3:0]),.b(b[3:0]),.gt(lsb_gt),.eq(lsb_eq),.lt(lsb_lt));

    // Implementation step 5: Combine the results
    // If MSBs are unequal, use the result directly
    assign gt = (msb_gt) || (msb_eq && lsb_gt);
    assign eq = (msb_eq && lsb_eq);
    assign lt = (msb_lt) || (msb_eq && lsb_lt);

    // Implementation step 6: Implement the logic
    // Ensure that the outputs are mutually exclusive
    // This is already guaranteed by the assign statements above
endmodule