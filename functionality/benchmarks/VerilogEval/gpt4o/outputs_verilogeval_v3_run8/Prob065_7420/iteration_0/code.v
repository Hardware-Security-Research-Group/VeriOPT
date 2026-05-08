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

// Step 2: NAND Gate Logic for First Gate
// Implementing the first 4-input NAND gate using inputs p1a, p1b, p1c, and p1d
assign p1y = ~(p1a & p1b & p1c & p1d);

// Step 3: NAND Gate Logic for Second Gate
// Implementing the second 4-input NAND gate using inputs p2a, p2b, p2c, and p2d
assign p2y = ~(p2a & p2b & p2c & p2d);

endmodule