module TopModule (
    input [3:0] x,  // 4-bit input
    output f        // Output
);

    // Step 2: Declare wires to hold each bit of the input x
    wire x1 = x[0];
    wire x2 = x[1];
    wire x3 = x[2];
    wire x4 = x[3];

    // Step 3: Implement the Boolean expression for f using the extracted bits of x
    // f = (x3 & ~x4 & ~x1) | (x3 & x4 & x1) | (~x3 & x4 & ~x1) | (~x3 & x4 & x1) | (x3 & ~x4 & x2)
    assign f = (x3 & ~x4 & ~x1) | 
               (x3 & x4 & x1) |
               (~x3 & x4 & ~x1) |
               (~x3 & x4 & x1) |
               (x3 & ~x4 & x2);

    // Step 4: Simplify the expression using logical operators to match the Karnaugh map
    // The expression is already simplified based on the given Karnaugh map

endmodule