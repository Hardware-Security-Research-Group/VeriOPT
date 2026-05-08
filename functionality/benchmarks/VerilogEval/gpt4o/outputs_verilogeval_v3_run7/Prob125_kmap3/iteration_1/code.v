module TopModule (
    input a,
    input b,
    input c,
    input d,
    output out
);

    // Corrected logic expression using the Karnaugh map:
    // Fix: Re-evaluated the logic expression to properly match the conditions.
    // The revised expression considers all necessary minterms and simplifies using don't-care conditions.
    assign out = (~c & d) | (c & ~d) | (b & d);

endmodule