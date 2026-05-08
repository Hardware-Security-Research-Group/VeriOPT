module TopModule (
    input a,
    input b,
    input c,
    input d,
    output out
);

    // Implement the corrected Boolean expression
    // Fix: Corrected the logic expression based on re-evaluation of the Karnaugh map
    // Corrected logic: out = c'd' + cd + a'c + a'b'd + b'c'd

    assign out = (~c & ~d) | (c & d) | (~a & c) | (~a & ~b & d) | (~b & ~c & d);

endmodule