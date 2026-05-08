module TopModule (
    input        sel,
    input  [7:0] a,
    input  [7:0] b,
    output [7:0] out
);

    // Fix: Implement correct multiplexer logic using a conditional operator
    assign out = (sel) ? b : a;

endmodule