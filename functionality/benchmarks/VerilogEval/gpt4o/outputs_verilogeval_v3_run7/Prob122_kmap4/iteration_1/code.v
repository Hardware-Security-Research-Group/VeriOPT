module TopModule(
    input a,
    input b,
    input c,
    input d,
    output out
);

// Fix: Corrected logical expression based on the evaluation of the Karnaugh map
// The expression is simplified to cover the correct minterms for output '1'
// Using product-of-sums or sum-of-products to minimize logic errors

// Correct expression: out = (c & ~d & b) | (~c & d & a)
assign out = (c & ~d & b) | (~c & d & a);

endmodule