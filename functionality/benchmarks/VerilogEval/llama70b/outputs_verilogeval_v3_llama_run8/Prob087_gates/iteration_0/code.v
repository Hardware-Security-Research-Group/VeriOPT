module TopModule(
    input  a,
    input  b,
    output out_and,
    output out_or,
    output out_xor,
    output out_nand,
    output out_nor,
    output out_xnor,
    output out_anotb
);

// Step 1: Declare the module and its ports (DONE above)

// Step 2: Implement the logic gates
// Step 3: Write the Verilog code for the logic gates
// Step 4: Assign the output values
assign out_and = a & b; // Step 2: Implement AND logic gate
assign out_or = a | b; // Step 2: Implement OR logic gate
assign out_xor = a ^ b; // Step 2: Implement XOR logic gate
assign out_nand = ~(a & b); // Step 2: Implement NAND logic gate
assign out_nor = ~(a | b); // Step 2: Implement NOR logic gate
assign out_xnor = ~(a ^ b); // Step 2: Implement XNOR logic gate
assign out_anotb = a & ~b; // Step 2: Implement AND NOT logic gate

endmodule