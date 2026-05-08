// Implement the digital system with four inputs (a, b, c, d) 
// that generates a logic-1 when 2, 7, or 15 appears on the inputs, 
// and a logic-0 when 0, 1, 4, 5, 6, 9, 10, 13, or 14 appears.

module TopModule(
    input a,
    input b,
    input c,
    input d,
    output out_sop, // Output for sum-of-products form
    output out_pos  // Output for product-of-sums form
);

    // Step 1: Determine the minimum sum-of-products (SOP) form for the output out_sop
    // The input combinations that produce a logic-1 output are:
    // 2: a=0, b=1, c=0, d=0
    // 7: a=0, b=1, c=1, d=1
    // 15: a=1, b=1, c=1, d=1
    // Minimum SOP expression for out_sop:
    // FIX: Simplify the SOP expression by combining terms
    assign out_sop = (a && b && c && d) || (!a && b && (c && d || !c && !d)); // FIX: Simplified SOP expression

    // Step 2: Determine the minimum product-of-sums (POS) form for the output out_pos
    // The input combinations that produce a logic-0 output are:
    // 0: a=0, b=0, c=0, d=0
    // 1: a=0, b=0, c=0, d=1
    // 4: a=0, b=1, c=0, d=0
    // 5: a=0, b=1, c=0, d=1
    // 6: a=0, b=1, c=1, d=0
    // 9: a=1, b=0, c=0, d=1
    // 10: a=1, b=0, c=1, d=0
    // 13: a=1, b=1, c=0, d=1
    // 14: a=1, b=1, c=0, d=0
    // Minimum POS expression for out_pos:
    // FIX: Simplify the POS expression by combining terms
    assign out_pos = !( (!a && !b) || (!c && !d) || (a && !b && !c && !d) || (a && !b && !c && d) || (a && !b && c && !d) || (a && b && !c && !d)); // FIX: Simplified POS expression

endmodule