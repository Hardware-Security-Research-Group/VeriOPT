module TopModule (
    input a,
    input b,
    input c,
    output out
);

    // Fix: Corrected logic expression based on Karnaugh map
    // The output should be 1 for all cases except when a=0, b=0, c=0
    // Correct logical expression: out = a | b | c
    assign out = a | b | c;

endmodule