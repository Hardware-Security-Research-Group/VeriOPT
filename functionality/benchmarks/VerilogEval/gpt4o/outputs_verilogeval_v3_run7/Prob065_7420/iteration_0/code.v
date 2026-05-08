module TopModule (
    input p1a,
    input p1b,
    input p1c,
    input p1d,
    input p2a,
    input p2b,
    input p2c,
    input p2d,
    output p1y,
    output p2y
);

// Step 2: Implement the First 4-input NAND Gate
// The first NAND gate takes inputs p1a, p1b, p1c, and p1d.
// The output of this gate is p1y, which is the NAND result of the four inputs.
assign p1y = ~(p1a & p1b & p1c & p1d);

// Step 3: Implement the Second 4-input NAND Gate
// The second NAND gate takes inputs p2a, p2b, p2c, and p2d.
// The output of this gate is p2y, which is the NAND result of these four inputs.
assign p2y = ~(p2a & p2b & p2c & p2d);

endmodule