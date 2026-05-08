// Step 1: Define the module TopModule with the given interface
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

// Step 2: Implement the 4-input NAND gate for p1y
// A 4-input NAND gate produces an output of 1 only if all inputs are 0
// We will use the built-in Verilog NAND operator (~) to implement this
assign p1y = ~(p1a & p1b & p1c & p1d);

// Step 3: Implement the 4-input NAND gate for p2y
// Similar to Step 2, we will use the built-in Verilog NAND operator (~) to implement this
assign p2y = ~(p2a & p2b & p2c & p2d);

endmodule