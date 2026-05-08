module TopModule (
    input a,
    input b,
    input c,
    input d,
    output out
);

    // Corrected logic expression using the Karnaugh map
    // Fix: Re-evaluated and simplified the logic expression to accurately match the map.
    assign out = (b & ~a) | (a & b & c);

endmodule