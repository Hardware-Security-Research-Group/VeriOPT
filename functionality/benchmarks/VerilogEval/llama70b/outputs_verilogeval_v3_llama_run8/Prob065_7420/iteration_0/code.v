// Step 1: Understand the 7420 Chip Functionality
// The 7420 chip has two 4-input NAND gates.
// Each NAND gate produces an output that is the logical NAND of its four inputs.

// Step 2: Implement the First NAND Gate
// Use a Verilog NAND operator (~) to implement the first NAND gate.
// The output of this gate should be p1y.
// The inputs to this gate should be p1a, p1b, p1c, and p1d.
module TopModule(
    input p1a, // Input port p1a
    input p1b, // Input port p1b
    input p1c, // Input port p1c
    input p1d, // Input port p1d
    input p2a, // Input port p2a
    input p2b, // Input port p2b
    input p2c, // Input port p2c
    input p2d, // Input port p2d
    output p1y, // Output port p1y
    output p2y  // Output port p2y
);
    // Implement the first NAND gate
    // Step 3: Combine the inputs using the bitwise AND operator (&)
    // and then apply the bitwise NOT operator (~) to get the NAND result
    assign p1y = ~(p1a & p1b & p1c & p1d); // Implement the first NAND gate
    
    // Step 4: Implement the Second NAND Gate
    // Use a Verilog NAND operator (~) to implement the second NAND gate.
    // The output of this gate should be p2y.
    // The inputs to this gate should be p2a, p2b, p2c, and p2d.
    // Implement the second NAND gate
    // Step 5: Combine the inputs using the bitwise AND operator (&)
    // and then apply the bitwise NOT operator (~) to get the NAND result
    assign p2y = ~(p2a & p2b & p2c & p2d); // Implement the second NAND gate
endmodule