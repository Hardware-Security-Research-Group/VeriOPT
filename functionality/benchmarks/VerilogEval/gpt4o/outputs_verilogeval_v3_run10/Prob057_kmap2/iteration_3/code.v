module TopModule (
    input a,
    input b,
    input c,
    input d,
    output out
);

    // Fix: Implement the correct boolean expression based on the refined Karnaugh map analysis
    wire term1, term2, term3, term4;

    // Term for c'd' (covers cells (00, 00), (00, 01))
    assign term1 = ~c & ~d;
    
    // Term for a'cd (covers cell (10, 01))
    assign term2 = ~a & c & d;
    
    // Term for b'd (covers cells (01, 10), (11, 10))
    assign term3 = ~b & d;
    
    // Term for a'b (covers cells (10, 00))
    assign term4 = ~a & b;

    // Combine all terms using logical OR to produce the output
    assign out = term1 | term2 | term3 | term4;

endmodule