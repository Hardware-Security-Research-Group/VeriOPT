module TopModule(
    input a,
    input b,
    input c,
    input d,
    output q
);

// Implementation of the combinational logic based on the derived truth table.
// The following logic expression is derived from analyzing the truth table:
// q = (a & ~b & c) | (~a & b & ~c & d) | (b & c) | (a & d)

// Step 1: Implement the logic expression for q
// The assign statement is used for combinational logic implementation.
assign q = (a & ~b & c) | (~a & b & ~c & d) | (b & c) | (a & d);

endmodule