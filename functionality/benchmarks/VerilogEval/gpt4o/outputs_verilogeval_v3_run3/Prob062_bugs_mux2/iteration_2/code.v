module TopModule (
    input        sel,
    input  [7:0] a,
    input  [7:0] b,
    output [7:0] out  // Fix: Revert Output Declaration to 8-bit
);

    // Fix: Correct the Assignment Operation to handle 8-bit vectors
    assign out = sel ? b : a;

endmodule