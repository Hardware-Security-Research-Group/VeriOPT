module TopModule (
    input a,
    input b,
    input c,
    input d,
    output out
);

    // Implement the corrected Boolean expression
    // Fix: Corrected the logic expression based on re-evaluation of the Karnaugh map
    // Original logic was incorrect. Updated to reflect the correct logic:
    // out = (~c & ~d) | (a & ~b) | (b & c & d) | (a & ~c) | (b & ~c & ~d);

    assign out = (~c & ~d) | (a & ~b) | (b & c & d) | (a & ~c) | (b & ~c & ~d);

endmodule