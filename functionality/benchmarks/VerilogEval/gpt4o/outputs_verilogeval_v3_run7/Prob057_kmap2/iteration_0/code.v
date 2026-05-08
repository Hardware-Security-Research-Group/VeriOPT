module TopModule (
    input a,
    input b,
    input c,
    input d,
    output out
);

    // Step 4.3: Implement Logic in Verilog
    // Express the simplified Boolean expression derived from the Karnaugh map
    // The logic derived from the Karnaugh map is F = c'd' + b'c + cd + a'cd'

    assign out = (~c & ~d) | (~b & c) | (c & d) | (~a & c & ~d);

endmodule