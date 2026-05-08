module TopModule (
    input a,
    input b,
    input c,
    input d,
    output out
);

// Fix: Using XOR to represent the checkerboard pattern from the Karnaugh map
// This expression captures the alternating pattern of 1s and 0s
assign out = a ^ b ^ c ^ d;

endmodule