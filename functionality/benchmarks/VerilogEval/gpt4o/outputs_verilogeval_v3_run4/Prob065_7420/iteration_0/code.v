// Step 1: Module Declaration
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

// Step 2: NAND Gate Logic
// Implementing the first 4-input NAND gate
// Inputs: p1a, p1b, p1c, p1d
// Output: p1y
assign p1y = !(p1a & p1b & p1c & p1d);

// Implementing the second 4-input NAND gate
// Inputs: p2a, p2b, p2c, p2d
// Output: p2y
assign p2y = !(p2a & p2b & p2c & p2d);

endmodule