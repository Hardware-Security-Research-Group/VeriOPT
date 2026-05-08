module TopModule (
    input a,
    input b,
    input c,
    input d,
    output out
);

    // Corrected logic expression using the Karnaugh map
    // Fix: Re-evaluated and simplified the logic expression to accurately match the map.
    assign out = (~a & b & d) | (b & c) | (a & ~b & c & ~d);

endmodule