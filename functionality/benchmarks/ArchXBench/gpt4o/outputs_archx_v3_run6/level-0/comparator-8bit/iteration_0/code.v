// Step 1.2: Define the 4-bit comparator module
module comparator_4bit(
    input [3:0] a,
    input [3:0] b,
    output gt,
    output eq,
    output lt
);
    // Compare the 4-bit inputs
    assign gt = (a > b);
    assign eq = (a == b);
    assign lt = (a < b);
endmodule

// Step 1.1: Define the 8-bit comparator module
module comparator_8bit(
    input [7:0] a,
    input [7:0] b,
    output gt,
    output eq,
    output lt
);
    // Step 2.1: Instantiate the first 4-bit comparator for MSBs
    wire gt_msb, eq_msb, lt_msb;
    comparator_4bit cmp_msb (
        .a(a[7:4]),
        .b(b[7:4]),
        .gt(gt_msb),
        .eq(eq_msb),
        .lt(lt_msb)
    );

    // Step 2.2: Instantiate the second 4-bit comparator for LSBs
    wire gt_lsb, eq_lsb, lt_lsb;
    comparator_4bit cmp_lsb (
        .a(a[3:0]),
        .b(b[3:0]),
        .gt(gt_lsb),
        .eq(eq_lsb),
        .lt(lt_lsb)
    );

    // Step 3.1: Define logic for the 8-bit comparison
    assign gt = gt_msb | (eq_msb & gt_lsb);
    assign eq = eq_msb & eq_lsb;
    assign lt = lt_msb | (eq_msb & lt_lsb);

    // Step 4.1: Ensure mutual exclusivity of outputs by logic design
    // This is inherently ensured by the above logic
endmodule