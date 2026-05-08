// Step 1: Module Declaration
module TopModule(
    input p1a,  // Input for first NAND gate
    input p1b,  // Input for first NAND gate
    input p1c,  // Input for first NAND gate
    input p1d,  // Input for first NAND gate
    input p2a,  // Input for second NAND gate
    input p2b,  // Input for second NAND gate
    input p2c,  // Input for second NAND gate
    input p2d,  // Input for second NAND gate
    output p1y, // Output for first NAND gate
    output p2y  // Output for second NAND gate
);

// Step 2: NAND Gate Logic Implementation
// Implementing the first 4-input NAND gate
assign p1y = ~(p1a & p1b & p1c & p1d);  // Logic for first NAND gate

// Implementing the second 4-input NAND gate
assign p2y = ~(p2a & p2b & p2c & p2d);  // Logic for second NAND gate

endmodule