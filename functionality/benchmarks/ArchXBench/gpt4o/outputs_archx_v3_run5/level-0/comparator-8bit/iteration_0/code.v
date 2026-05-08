// 4-bit Comparator Module
module comparator_4bit(input [3:0] a, input [3:0] b, output gt, eq, lt);
    // Compare two 4-bit numbers
    assign gt = (a > b);
    assign eq = (a == b);
    assign lt = (a < b);
endmodule

// 8-bit Comparator Module
module comparator_8bit(input [7:0] a, input [7:0] b, output gt, eq, lt);

    // Step 2: Instantiate Two 4-bit Comparators
    // Wires for MSB comparator
    wire gt_msb, eq_msb, lt_msb;
    // Instantiate the first 4-bit comparator for the MSBs
    comparator_4bit comp_msb (
        .a(a[7:4]), 
        .b(b[7:4]), 
        .gt(gt_msb), 
        .eq(eq_msb), 
        .lt(lt_msb)
    );

    // Wires for LSB comparator
    wire gt_lsb, eq_lsb, lt_lsb;
    // Instantiate the second 4-bit comparator for the LSBs
    comparator_4bit comp_lsb (
        .a(a[3:0]), 
        .b(b[3:0]), 
        .gt(gt_lsb), 
        .eq(eq_lsb), 
        .lt(lt_lsb)
    );

    // Step 4: Define the Logic for 8-bit Comparison
    // Logic to determine the greater than output
    assign gt = gt_msb || (eq_msb && gt_lsb);
    // Logic to determine the equal output
    assign eq = eq_msb && eq_lsb;
    // Logic to determine the less than output
    assign lt = lt_msb || (eq_msb && lt_lsb);

endmodule