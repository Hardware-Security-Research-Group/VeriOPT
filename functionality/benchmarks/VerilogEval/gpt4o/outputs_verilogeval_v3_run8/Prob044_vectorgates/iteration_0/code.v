module TopModule(
    input [2:0] a,         // 3-bit input a
    input [2:0] b,         // 3-bit input b
    output [2:0] out_or_bitwise, // 3-bit output for bitwise OR
    output out_or_logical, // 1-bit output for logical OR
    output [5:0] out_not   // 6-bit output for NOT operation
);

// Step 1: Compute the bitwise OR of `a` and `b`
// Assign the result to `out_or_bitwise`
assign out_or_bitwise = a | b;

// Step 2: Compute the logical OR of `a` and `b`
// Assign the result to `out_or_logical`
assign out_or_logical = |a || |b;

// Step 3: Compute the bitwise NOT of `a` and `b`
// Assign the inverse of `b` to the upper half of `out_not` (bits [5:3])
// Assign the inverse of `a` to the lower half of `out_not` (bits [2:0])
assign out_not = {~b, ~a};

endmodule