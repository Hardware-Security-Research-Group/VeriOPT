// Step 1: Determine the minimum sum-of-products (SOP) form for the output out_sop
// Step 2: Determine the minimum product-of-sums (POS) form for the output out_pos

// Step 3: Implement the SOP expression for out_sop
// Step 4: Implement the POS expression for out_pos
// Step 5: Combine the SOP and POS expressions into a single module

module TopModule(
    input a,
    input b,
    input c,
    input d,
    output out_sop, // Output for sum-of-products form
    output out_pos  // Output for product-of-sums form
);

    // Step 3: Implement the SOP expression for out_sop
    // The input combinations that produce a logic-1 output are:
    // 2: a=0, b=1, c=0, d=0
    // 7: a=0, b=1, c=1, d=1
    // 15: a=1, b=1, c=1, d=1
    // Minimum SOP expression for out_sop:
    assign out_sop = (!a && b && !c && !d) || (!a && b && c && d) || (a && b && c && d);

    // Step 4: Implement the POS expression for out_pos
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
    assign out_pos = !( (!a && !b && !c && !d) || 
                      (!a && !b && !c && d) || 
                      (!a && !b && c && !d) || 
                      (!a && !b && c && d) || 
                      (!a && b && !c && !d) || 
                      (!a && b && !c && d) || 
                      (!a && b && c && !d) || 
                      (a && !b && !c && !d) || 
                      (a && !b && !c && d) || 
                      (a && !b && c && !d) || 
                      (a && b && !c && !d) || 
                      (a && b && !c && d) || 
                      (a && b && c && !d) );

endmodule