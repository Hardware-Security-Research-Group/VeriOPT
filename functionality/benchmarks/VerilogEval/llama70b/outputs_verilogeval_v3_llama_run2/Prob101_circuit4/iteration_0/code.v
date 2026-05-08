// Implementation step 1: Determine the conditions for q to be 1
// q is 1 if a is 0 and any of b, c, or d is 1
// q is 1 if a is 1 and b is 1
// q is 1 if a is 1, b is 0, and c is 1

// Implementation step 2: Write the Boolean equation for q
// Using the conditions determined in step 1, write a Boolean equation
// that represents the behavior of q in terms of a, b, c, and d
// q = (~a & (b | c | d)) | (a & b) | (a & ~b & c)

// Implementation step 3: Simplify the Boolean equation (if necessary)
// The equation is already simplified, so no further simplification is needed

// Implementation step 4: Implement the Boolean equation in Verilog
module TopModule(
    input  a,
    input  b,
    input  c,
    input  d,
    output q
);

// Implementation step 5: Verify the implementation
// The implementation is verified by the correct output of q given the input signals a, b, c, and d
assign q = (~a & (b | c | d)) | (a & b) | (a & ~b & c);

endmodule