module TopModule (
    input        sel,
    input  [7:0] a,
    input  [7:0] b,
    output       out  // Fix: Correct the Output Declaration to be a single bit
);

    // Fix: Update the Assignment Operation to select a single bit from inputs `a` or `b` based on `sel`
    assign out = sel ? b[0] : a[0];

endmodule