module TopModule(
    input a,
    input b,
    input c,
    input d,
    output q
);

// Step 1: Implement the logic equation derived from the truth table
// q = (~a & ~b & ~c & ~d) | (~a & ~b & c & d) | 
//     (~a & b & ~c & d) | (~a & b & c & ~d) |
//     (a & ~b & ~c & d) | (a & ~b & c & ~d) |
//     (a & b & ~c & ~d) | (a & b & c & d)

assign q = (~a & ~b & ~c & ~d) | 
           (~a & ~b & c & d) | 
           (~a & b & ~c & d) | 
           (~a & b & c & ~d) | 
           (a & ~b & ~c & d) | 
           (a & ~b & c & ~d) | 
           (a & b & ~c & ~d) | 
           (a & b & c & d);

endmodule