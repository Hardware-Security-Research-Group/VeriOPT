// Step 1: Understand the 7420 Chip Functionality
// The 7420 chip has two 4-input NAND gates.
// Each NAND gate produces an output of 0 only if all inputs are 1.
// Otherwise, the output is 1.

// Step 2: Determine the Output Equations
// For the first NAND gate (p1y), the output equation is: p1y = ~(p1a & p1b & p1c & p1d)
// For the second NAND gate (p2y), the output equation is: p2y = ~(p2a & p2b & p2c & p2d)

// Step 3: Implement the NAND Gates in Verilog
// Use the `~` operator to implement the NOT operation.
// Use the `&` operator to implement the AND operation.

// Step 4: Write the Verilog Module
// Declare the module `TopModule` with the specified input and output ports.
module TopModule(
    input  p1a,  // Step 4: Declare input port p1a
    input  p1b,  // Step 4: Declare input port p1b
    input  p1c,  // Step 4: Declare input port p1c
    input  p1d,  // Step 4: Declare input port p1d
    input  p2a,  // Step 4: Declare input port p2a
    input  p2b,  // Step 4: Declare input port p2b
    input  p2c,  // Step 4: Declare input port p2c
    input  p2d,  // Step 4: Declare input port p2d
    output p1y,  // Step 4: Declare output port p1y
    output p2y   // Step 4: Declare output port p2y
);

// Step 3: Implement the NAND Gates in Verilog
assign p1y = ~(p1a & p1b & p1c & p1d);  // Step 3: Implement the first NAND gate
assign p2y = ~(p2a & p2b & p2c & p2d);  // Step 3: Implement the second NAND gate

endmodule