// 4-bit Comparator Module
module comparator_4bit(
    input [3:0] a,
    input [3:0] b,
    output gt,
    output eq,
    output lt
);
    // Compare the 4-bit inputs
    assign gt = (a > b);  // a is greater than b
    assign eq = (a == b); // a is equal to b
    assign lt = (a < b);  // a is less than b
endmodule

// 8-bit Comparator Module
module comparator_8bit(
    input [7:0] a,
    input [7:0] b,
    output gt,
    output eq,
    output lt
);
    // Step 1: Instantiate Two 4-bit Comparators
    // Substep 1a: Instantiate the comparator for MSBs
    wire gt_msb, eq_msb, lt_msb;
    comparator_4bit comp_msb (
        .a(a[7:4]),
        .b(b[7:4]),
        .gt(gt_msb),
        .eq(eq_msb),
        .lt(lt_msb)
    );

    // Substep 1b: Instantiate the comparator for LSBs
    wire gt_lsb, eq_lsb, lt_lsb;
    comparator_4bit comp_lsb (
        .a(a[3:0]),
        .b(b[3:0]),
        .gt(gt_lsb),
        .eq(eq_lsb),
        .lt(lt_lsb)
    );

    // Step 2: Connect the Outputs of the 4-bit Comparators to Decision Logic
    // Substep 2a & 2b: Use MSB results unless equal, then check LSBs
    // Step 3: Define Output Logic for the 8-bit Comparator
    assign gt = gt_msb || (eq_msb && gt_lsb);  // Substep 3a
    assign eq = eq_msb && eq_lsb;              // Substep 3b
    assign lt = lt_msb || (eq_msb && lt_lsb);  // Substep 3c

    // Step 4: Ensure Outputs are Mutually Exclusive
    // The logic inherently ensures mutual exclusivity based on the comparator outputs
endmodule