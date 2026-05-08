module TopModule (
    input a,
    input b,
    input c,
    input d,
    output q
);

// Step 1: Define the logic expression for q based on the truth table analysis
// q = (a'b'c'd') + (a'b'cd) + (a'bc'd) + (a'bc'd') + (ab'c'd') + (a'bc'd) + (ab'c'd) + (abc'd)
// where ' represents NOT operation

assign q = (~a & ~b & ~c & ~d) |  // Case: 0000
           (~a & ~b & c & d)   |  // Case: 0011
           (~a & b & ~c & d)   |  // Case: 0101
           (~a & b & c & ~d)   |  // Case: 0110
           (a & ~b & ~c & d)   |  // Case: 1001
           (a & ~b & c & ~d)   |  // Case: 1010
           (a & b & ~c & ~d)   |  // Case: 1100
           (a & b & c & ~d);      // Case: 1110

// Step 2: The assign statement implements the combinational logic
// The logic expression is directly mapped to the output q

endmodule