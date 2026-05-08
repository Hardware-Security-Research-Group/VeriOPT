module TopModule (
    input a,
    input b,
    input c,
    input d,
    output out
);

    // Step 1: Implement the boolean expression for group c'd'
    wire term1;
    assign term1 = ~c & ~d;
    
    // Step 2: Implement the boolean expression for group c'd
    wire term2;
    assign term2 = ~c & d;
    
    // Step 3: Implement the boolean expression for group cd'b
    wire term3;
    assign term3 = c & ~d & b;
    
    // Step 4: Implement the boolean expression for group cd
    wire term4;
    assign term4 = c & d;
    
    // Step 5: Combine all the terms using logical OR to produce the output
    assign out = term1 | term2 | term3 | term4;

endmodule