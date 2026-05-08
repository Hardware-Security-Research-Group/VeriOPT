// Step 1: Module Declaration
module comparator_4bit(input [3:0] a, input [3:0] b, output gt, output eq, output lt);
    // implementation of 4-bit comparator
    assign gt = (a > b);
    assign eq = (a == b);
    assign lt = (a < b);
endmodule

// Step 1: Module Declaration
module comparator_8bit(input [7:0] a, input [7:0] b, output gt, output eq, output lt);
    // Step 2: Submodule Instantiation
    // upper 4-bit comparison
    wire msb_gt, msb_eq, msb_lt;
    comparator_4bit msb_comp(.a(a[7:4]), .b(b[7:4]), .gt(msb_gt), .eq(msb_eq), .lt(msb_lt));

    // Step 3: Lower 4-bit Comparison
    // lower 4-bit comparison
    wire lsb_gt, lsb_eq, lsb_lt;
    comparator_4bit lsb_comp(.a(a[3:0]), .b(b[3:0]), .gt(lsb_gt), .eq(lsb_eq), .lt(lsb_lt));

    // Step 4: Final Output Logic
    // use the outputs of the upper and lower 4-bit comparisons to determine the final outputs
    assign gt = msb_gt | (msb_eq & lsb_gt); // if upper 4 bits are unequal, use the result directly
    assign eq = msb_eq & lsb_eq; // if upper 4 bits are equal, use the result of the lower 4-bit comparison
    assign lt = msb_lt | (msb_eq & lsb_lt); // ensure that the final outputs are mutually exclusive

    // Step 5: Mutual Exclusivity
    // ensure that the final outputs gt, eq, and lt are mutually exclusive
    // this is already ensured by the assignments above
endmodule