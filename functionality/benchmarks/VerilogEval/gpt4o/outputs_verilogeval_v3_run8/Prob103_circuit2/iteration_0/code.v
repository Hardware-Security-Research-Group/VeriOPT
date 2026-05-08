module TopModule (
    input a,
    input b,
    input c,
    input d,
    output q
);

// Implementation Step 1: Declare the module TopModule with input and output ports
// The inputs are a, b, c, d and the output is q

// Implementation Step 2: Implement the combinational logic
// q = (a'b'c'd') + (a'b'cd) + (a'bc'd) + (ab'c'd) + (abc'd') + (abcd)
// Using logical operators to implement the boolean expression

assign q = (~a & ~b & ~c & ~d) |    // a'b'c'd'
           (~a & ~b &  c &  d) |    // a'b'cd
           (~a &  b & ~c &  d) |    // a'bc'd
           ( a & ~b & ~c &  d) |    // ab'c'd
           ( a &  b & ~c & ~d) |    // abc'd'
           ( a &  b &  c &  d);     // abcd

// Implementation Step 3: Verify the implementation
// The logic directly corresponds to the truth table provided

endmodule