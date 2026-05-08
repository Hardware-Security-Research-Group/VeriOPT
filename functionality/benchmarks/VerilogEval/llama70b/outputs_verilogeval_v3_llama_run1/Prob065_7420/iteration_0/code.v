// Step 1: Understand the 7420 Chip Functionality
// The 7420 chip has two 4-input NAND gates.
// Each NAND gate takes four inputs and produces one output.
// The output of a NAND gate is 1 only if all inputs are 0.

// Step 2: Define the Module Interface
module TopModule(
    // The module TopModule has 8 input ports: p1a, p1b, p1c, p1d, p2a, p2b, p2c, p2d.
    input p1a, 
    input p1b, 
    input p1c, 
    input p1d, 
    input p2a, 
    input p2b, 
    input p2c, 
    input p2d, 
    // The module TopModule has 2 output ports: p1y, p2y.
    output p1y, 
    output p2y
);

    // Step 3: Implement the First 4-Input NAND Gate
    // The first NAND gate takes inputs p1a, p1b, p1c, p1d and produces output p1y.
    // The output p1y is 1 only if all inputs p1a, p1b, p1c, p1d are 0.
    assign p1y = ~(p1a & p1b & p1c & p1d); // Using the NAND operator (~) to implement the NAND gate

    // Step 4: Implement the Second 4-Input NAND Gate
    // The second NAND gate takes inputs p2a, p2b, p2c, p2d and produces output p2y.
    // The output p2y is 1 only if all inputs p2a, p2b, p2c, p2d are 0.
    assign p2y = ~(p2a & p2b & p2c & p2d); // Using the NAND operator (~) to implement the NAND gate

    // Step 5: Write the Verilog Code
    // The above assign statements implement the required functionality

endmodule