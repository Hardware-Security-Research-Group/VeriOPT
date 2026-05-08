module TopModule(
    input a,
    input b,
    input c,
    input d,
    output out
);

    // Fix: Updated logic based on re-evaluation of Karnaugh map
    // New simplified Boolean expression: out = (b & c) | (a & b)
    assign out = (b & c) | (a & b);

endmodule