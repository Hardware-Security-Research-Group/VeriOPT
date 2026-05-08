module TopModule (
    input a,
    input b,
    input c,
    input d,
    output out
);

    // Step 2: Implement the logic expression derived from the Karnaugh map
    // Using Sum of Products (SOP) derived from positions where output is '1'
    assign out = (!c && !d && a && !b) ||  // From position cd = 00, ab = 01
                 (!c && !d && !a && b) ||  // From position cd = 00, ab = 10
                 (!c && d && !a && !b) ||  // From position cd = 01, ab = 00
                 (!c && d && a && b) ||    // From position cd = 01, ab = 11
                 (c && !d && !a && !b) ||  // From position cd = 10, ab = 00
                 (c && !d && a && b) ||    // From position cd = 10, ab = 11
                 (c && d && a && !b) ||    // From position cd = 11, ab = 01
                 (c && d && !a && b);      // From position cd = 11, ab = 10

endmodule