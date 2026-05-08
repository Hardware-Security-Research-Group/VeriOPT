// Implementation of a module named TopModule which functions as the 7420 chip with two 4-input NAND gates

// Step 1: Declare the module TopModule with the specified input and output ports
module TopModule(
    input p1a,  // Input for the first NAND gate
    input p1b,  // Input for the first NAND gate
    input p1c,  // Input for the first NAND gate
    input p1d,  // Input for the first NAND gate
    input p2a,  // Input for the second NAND gate
    input p2b,  // Input for the second NAND gate
    input p2c,  // Input for the second NAND gate
    input p2d,  // Input for the second NAND gate
    output p1y, // Output of the first NAND gate
    output p2y  // Output of the second NAND gate
);

    // Step 2: Implement the first 4-input NAND gate
    // p1y should be the NAND of p1a, p1b, p1c, and p1d
    assign p1y = ~(p1a & p1b & p1c & p1d);

    // Step 3: Implement the second 4-input NAND gate
    // p2y should be the NAND of p2a, p2b, p2c, and p2d
    assign p2y = ~(p2a & p2b & p2c & p2d);

endmodule