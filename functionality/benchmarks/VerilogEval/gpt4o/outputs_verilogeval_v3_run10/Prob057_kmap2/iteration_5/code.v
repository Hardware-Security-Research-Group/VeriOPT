module TopModule (
    input a,
    input b,
    input c,
    input d,
    output out
);

    // Fix: Implement the correct boolean expression based on the refined Karnaugh map analysis
    wire term1, term2, term3;

    // Term for a'c (covers cells (00, 00), (00, 01), (10, 00))
    assign term1 = ~a & c;
    
    // Term for c'd (covers cells (00, 10), (01, 10))
    assign term2 = ~c & d;
    
    // Term for b'd (covers cells (01, 11), (11, 11))
    assign term3 = ~b & d;

    // Combine all terms using logical OR to produce the output
    assign out = term1 | term2 | term3;

endmodule