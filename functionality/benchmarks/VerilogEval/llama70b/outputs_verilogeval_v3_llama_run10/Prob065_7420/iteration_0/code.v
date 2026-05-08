// Step 1: Define the module TopModule with the specified interface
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

// Step 3: Implement the first 4-input NAND gate
// The first 4-input NAND gate should produce an output of 0 if all four inputs (p1a, p1b, p1c, p1d) are 1. Otherwise, it should produce an output of 1.
assign p1y = ~(p1a & p1b & p1c & p1d); // Implementation of the first 4-input NAND gate

// Step 4: Implement the second 4-input NAND gate
// The second 4-input NAND gate should produce an output of 0 if all four inputs (p2a, p2b, p2c, p2d) are 1. Otherwise, it should produce an output of 1.
assign p2y = ~(p2a & p2b & p2c & p2d); // Implementation of the second 4-input NAND gate

// Step 5: The two NAND gates are combined into a single module, TopModule
// No additional code is required for this step, as the assignments in Steps 3 and 4 are sufficient

endmodule