// Step 1: Declare the module and its ports
module TopModule(
    input  a,      // input port a
    input  b,      // input port b
    output out_and,  // output port for AND operation
    output out_or,   // output port for OR operation
    output out_xor,  // output port for XOR operation
    output out_nand, // output port for NAND operation
    output out_nor,  // output port for NOR operation
    output out_xnor, // output port for XNOR operation
    output out_anotb // output port for A AND NOT B operation
);

// Step 2 and 3: Implement the combinational logic for each output
// For out_and: implement the logic for a AND b
// Step 4: Assign the output values
assign out_and = a & b; // implementing AND operation

// For out_or: implement the logic for a OR b
assign out_or = a | b; // implementing OR operation

// For out_xor: implement the logic for a XOR b
assign out_xor = a ^ b; // implementing XOR operation

// For out_nand: implement the logic for a NAND b
assign out_nand = ~(a & b); // implementing NAND operation

// For out_nor: implement the logic for a NOR b
assign out_nor = ~(a | b); // implementing NOR operation

// For out_xnor: implement the logic for a XNOR b
assign out_xnor = ~(a ^ b); // implementing XNOR operation

// For out_anotb: implement the logic for a AND NOT b
assign out_anotb = a & ~b; // implementing A AND NOT B operation

endmodule