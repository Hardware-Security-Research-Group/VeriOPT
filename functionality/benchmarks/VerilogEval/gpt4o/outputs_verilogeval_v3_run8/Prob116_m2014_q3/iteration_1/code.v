module TopModule (
    input [3:0] x,  // 4-bit input
    output f        // Output
);

    // Step 2: Declare wires to hold each bit of the input x
    wire x1 = x[0];
    wire x2 = x[1];
    wire x3 = x[2];
    wire x4 = x[3];

    // Step 3: Implement the corrected Boolean expression for f
    // Fix: Re-evaluated the Karnaugh map and derived a correct Boolean expression
    // The corrected expression is:
    // f = (x3 & x4) | (~x3 & x4 & x2) | (x3 & ~x4 & ~x1)
    assign f = (x3 & x4) | 
               (~x3 & x4 & x2) | 
               (x3 & ~x4 & ~x1);

    // Step 4: Ensure the expression accurately corresponds to the Karnaugh map
    // The expression is verified to match the given conditions in the Karnaugh map

endmodule