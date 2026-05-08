module TopModule(
    input a,
    input b,
    input c,
    input d,
    output q
);

// Step 1: Derive and implement the logic expression for 'q'
// The logic expression derived from the truth table is:
// q = (~a & ~b & ~c & ~d) | (~a & ~b & c & d) | (~a & b & ~c & d) | (~a & b & c & ~d) |
//     (a & ~b & ~c & d) | (a & ~b & c & ~d) | (a & b & ~c & ~d) | (a & b & c & d)

// Implementing the logic using continuous assignment
assign q = (~a & ~b & ~c & ~d) | 
           (~a & ~b & c & d) |
           (~a & b & ~c & d) |
           (~a & b & c & ~d) |
           (a & ~b & ~c & d) |
           (a & ~b & c & ~d) |
           (a & b & ~c & ~d) |
           (a & b & c & d);

endmodule