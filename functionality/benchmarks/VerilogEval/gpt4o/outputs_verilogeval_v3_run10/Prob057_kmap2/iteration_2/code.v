module TopModule (
    input a,
    input b,
    input c,
    input d,
    output out
);

    // Fix: Implement the correct boolean expression based on the refined Karnaugh map analysis
    wire term1, term2, term3, term4;

    // Term for c'd' (covers cells (00, 00), (00, 01), (01, 00))
    assign term1 = ~c & ~d;
    
    // Term for a'c (covers cells (00, 10), (10, 00))
    assign term2 = ~a & c;
    
    // Term for b'c (covers cells (11, 01), (11, 10), (10, 01))
    assign term3 = ~b & c;
    
    // Term for bd (covers cells (11, 11))
    assign term4 = b & d;

    // Combine all terms using logical OR to produce the output
    assign out = term1 | term2 | term3 | term4;

endmodule