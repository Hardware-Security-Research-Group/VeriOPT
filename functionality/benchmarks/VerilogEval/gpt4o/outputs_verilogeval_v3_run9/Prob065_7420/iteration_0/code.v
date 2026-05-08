// Top-level module implementing the 7420 chip functionality with two 4-input NAND gates
module TopModule(
    input  p1a,    // Input for the first NAND gate
    input  p1b,    // Input for the first NAND gate
    input  p1c,    // Input for the first NAND gate
    input  p1d,    // Input for the first NAND gate
    input  p2a,    // Input for the second NAND gate
    input  p2b,    // Input for the second NAND gate
    input  p2c,    // Input for the second NAND gate
    input  p2d,    // Input for the second NAND gate
    output p1y,    // Output for the first NAND gate
    output p2y     // Output for the second NAND gate
);

// Step 2a: Implement the first 4-input NAND gate
// The output p1y is the negation of the logical AND of inputs p1a, p1b, p1c, and p1d
assign p1y = ~(p1a & p1b & p1c & p1d);

// Step 2b: Implement the second 4-input NAND gate
// The output p2y is the negation of the logical AND of inputs p2a, p2b, p2c, and p2d
assign p2y = ~(p2a & p2b & p2c & p2d);

endmodule