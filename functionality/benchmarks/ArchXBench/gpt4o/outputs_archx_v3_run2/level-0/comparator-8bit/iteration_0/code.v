module comparator_4bit(
    input [3:0] a,
    input [3:0] b,
    output gt,
    output eq,
    output lt
);
    // Compare each bit from MSB to LSB
    assign gt = (a > b);
    assign eq = (a == b);
    assign lt = (a < b);
endmodule

module comparator_8bit(
    input [7:0] a,
    input [7:0] b,
    output gt,
    output eq,
    output lt
);

    // Internal signals for MSB and LSB comparator outputs
    wire gt_msb, eq_msb, lt_msb;
    wire gt_lsb, eq_lsb, lt_lsb;

    // Step 2: Instantiate comparator_4bit modules for MSBs
    comparator_4bit msb_comparator (
        .a(a[7:4]),
        .b(b[7:4]),
        .gt(gt_msb),
        .eq(eq_msb),
        .lt(lt_msb)
    );

    // Step 2: Instantiate comparator_4bit modules for LSBs
    comparator_4bit lsb_comparator (
        .a(a[3:0]),
        .b(b[3:0]),
        .gt(gt_lsb),
        .eq(eq_lsb),
        .lt(lt_lsb)
    );

    // Step 4: Logic for 8-bit comparison
    assign gt = gt_msb || (eq_msb && gt_lsb);
    assign lt = lt_msb || (eq_msb && lt_lsb);
    assign eq = eq_msb && eq_lsb;

endmodule