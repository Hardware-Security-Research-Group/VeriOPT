module TopModule (
    input a,
    input b,
    input c,
    input d,
    output out
);

    // Step 1: Declare intermediate wires for logical operations
    wire not_a, not_b, not_c, not_d;
    wire term1, term2, term3, term4;

    // Step 2: Implement NOT gates for each input
    assign not_a = ~a;
    assign not_b = ~b;
    assign not_c = ~c;
    assign not_d = ~d;

    // Step 3: Implement the expression from the Karnaugh map simplification
    // Expression: out = not_c & not_d | a & not_b & not_d | not_c & b | not_a & b

    // Step 3a: Calculate each term of the expression
    assign term1 = not_c & not_d;        // Group 1: cd = 00, ab = 00 and 01
    assign term2 = a & not_b & not_d;    // Group 2: cd = 00, ab = 10 and cd = 01, ab = 10
    assign term3 = not_c & b;            // Group 3: cd = 10, ab = 00 and 01
    assign term4 = not_a & b;            // Group 4: cd = 01, ab = 00 and cd = 00, ab = 00

    // Step 4: Combine terms using OR gates to form the final output
    assign out = term1 | term2 | term3 | term4;

endmodule