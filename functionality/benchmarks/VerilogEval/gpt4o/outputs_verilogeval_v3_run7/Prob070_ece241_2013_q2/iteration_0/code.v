module TopModule (
    input a,
    input b,
    input c,
    input d,
    output out_sop,
    output out_pos
);

    // Step 2: Implement the SOP form (minimum sum of products)
    // out_sop = (!a && !b && c && !d) || (!a && b && c && d) || (a && b && c && d)
    assign out_sop = 
        (!a && !b && c && !d) || // Corresponds to input combination for 2
        (!a && b && c && d)   || // Corresponds to input combination for 7
        (a && b && c && d);      // Corresponds to input combination for 15

    // Step 3: Implement the POS form (minimum product of sums)
    // out_pos = (a || b || !c || d) && (a || !b || !c || d) && (!a || b || !c || d) && (!a || !b || c || !d) && (!a || !b || !c || d)
    assign out_pos = 
        (a || b || !c || d)   && // Corresponds to input combination for 0, 1, 4, 5, 6, 9, 10, 13, 14
        (a || !b || !c || d)  && 
        (!a || b || !c || d)  && 
        (!a || !b || c || !d) && 
        (!a || !b || !c || d);

endmodule