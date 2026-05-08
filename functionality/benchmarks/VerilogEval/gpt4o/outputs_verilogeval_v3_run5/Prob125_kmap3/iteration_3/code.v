module TopModule(
    input a,
    input b,
    input c,
    input d,
    output out
);

    // Fix: Updated logic based on re-evaluation of Karnaugh map
    // New simplified Boolean expression: out = b & (c | ~a)
    assign out = b & (c | ~a);

endmodule