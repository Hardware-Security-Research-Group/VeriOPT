module TopModule (
    input        sel,
    input  [7:0] a,
    input  [7:0] b,
    output [7:0] out  // Ensure output is correctly declared as an 8-bit vector
);

    // Implement the correct logic for a 2-to-1 multiplexer using the conditional operator
    assign out = sel ? b : a;  // Select `b` if `sel` is 1, otherwise select `a`

endmodule