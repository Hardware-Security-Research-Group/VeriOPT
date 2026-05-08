module TopModule(
    input  p1a,
    input  p1b,
    input  p1c,
    input  p1d,
    input  p2a,
    input  p2b,
    input  p2c,
    input  p2d,
    output p1y,
    output p2y
);

// Step 3: Implement the First 4-Input NAND Gate
// The output p1y will be 0 only if all inputs (p1a, p1b, p1c, p1d) are 1.
// Otherwise, p1y will be 1.
assign p1y = ~(p1a & p1b & p1c & p1d);

// Step 4: Implement the Second 4-Input NAND Gate
// The output p2y will be 0 only if all inputs (p2a, p2b, p2c, p2d) are 1.
// Otherwise, p2y will be 1.
assign p2y = ~(p2a & p2b & p2c & p2d);

endmodule