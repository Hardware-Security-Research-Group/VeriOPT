// Implementation step 1: Module Declaration
module TopModule(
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

// Implementation step 2: NAND Gate Implementation
// Implementation step 3: NAND Gate Logic
// The output of a NAND gate is 0 only if all inputs are 1
// Use the logical NOT operator (~) and the logical AND operator (&) to implement the NAND operation
assign p1y = ~(p1a & p1b & p1c & p1d); // Implementation step 4: Output Assignment for first NAND gate
assign p2y = ~(p2a & p2b & p2c & p2d); // Implementation step 4: Output Assignment for second NAND gate

// Implementation step 5: Final Module
// The module is now complete and implements the same functionality as the 7420 chip

endmodule