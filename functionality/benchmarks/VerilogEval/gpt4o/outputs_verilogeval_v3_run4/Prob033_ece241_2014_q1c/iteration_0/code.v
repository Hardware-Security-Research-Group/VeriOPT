module TopModule (
    input  [7:0] a, // 8-bit input a
    input  [7:0] b, // 8-bit input b
    output [7:0] s, // 8-bit output s
    output overflow // 1-bit output overflow
);

// Step 2: Add the Two Numbers
// Perform 2's complement addition of a and b
assign s = a + b;

// Step 3: Detect Overflow
// Overflow occurs if:
// 1. Both a and b are positive, and their sum is negative.
// 2. Both a and b are negative, and their sum is positive.
assign overflow = (~a[7] & ~b[7] & s[7]) | (a[7] & b[7] & ~s[7]);

endmodule