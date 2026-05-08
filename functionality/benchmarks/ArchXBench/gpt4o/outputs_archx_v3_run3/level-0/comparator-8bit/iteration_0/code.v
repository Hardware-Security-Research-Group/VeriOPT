// 4-bit comparator module
module comparator_4bit(
    input [3:0] a,
    input [3:0] b,
    output gt,    // '1' if a > b
    output eq,    // '1' if a == b
    output lt     // '1' if a < b
);
    assign gt = (a > b);
    assign eq = (a == b);
    assign lt = (a < b);
endmodule

// 8-bit comparator module using two 4-bit comparators
module comparator_8bit(
    input [7:0] a,    // First 8-bit input
    input [7:0] b,    // Second 8-bit input
    output reg gt,    // '1' if a > b
    output reg eq,    // '1' if a == b
    output reg lt     // '1' if a < b
);

    // Internal wires to connect outputs of 4-bit comparators
    wire gt_msb, eq_msb, lt_msb; // For most significant bits (MSBs)
    wire gt_lsb, eq_lsb, lt_lsb; // For least significant bits (LSBs)

    // Step 2: Instantiate the first 4-bit comparator for MSBs
    comparator_4bit comp_msb (
        .a(a[7:4]),
        .b(b[7:4]),
        .gt(gt_msb),
        .eq(eq_msb),
        .lt(lt_msb)
    );

    // Step 2: Instantiate the second 4-bit comparator for LSBs
    comparator_4bit comp_lsb (
        .a(a[3:0]),
        .b(b[3:0]),
        .gt(gt_lsb),
        .eq(eq_lsb),
        .lt(lt_lsb)
    );

    // Step 4: Combine results from the two 4-bit comparators
    always @(*) begin
        // Determine gt for 8-bit comparator
        if (gt_msb) begin
            gt = 1;
            eq = 0;
            lt = 0;
        end else if (eq_msb && gt_lsb) begin
            gt = 1;
            eq = 0;
            lt = 0;
        end else if (eq_msb && eq_lsb) begin
            gt = 0;
            eq = 1;
            lt = 0;
        end else if (lt_msb || (eq_msb && lt_lsb)) begin
            gt = 0;
            eq = 0;
            lt = 1;
        end else begin
            gt = 0;
            eq = 0;
            lt = 0;
        end
    end

endmodule