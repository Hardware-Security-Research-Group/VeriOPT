module TopModule (
    input a,      // Step 2: Input port 'a'
    input b,      // Step 2: Input port 'b'
    output out_and,   // Step 2: Output port for AND operation
    output out_or,    // Step 2: Output port for OR operation
    output out_xor,   // Step 2: Output port for XOR operation
    output out_nand,  // Step 2: Output port for NAND operation
    output out_nor,   // Step 2: Output port for NOR operation
    output out_xnor,  // Step 2: Output port for XNOR operation
    output out_anotb  // Step 2: Output port for AND-NOT operation
);

// Step 3: Logic Implementation
assign out_and = a & b;     // (1) Logical AND
assign out_or = a | b;      // (2) Logical OR
assign out_xor = a ^ b;     // (3) Logical XOR
assign out_nand = ~(a & b); // (4) Logical NAND
assign out_nor = ~(a | b);  // (5) Logical NOR
assign out_xnor = ~(a ^ b); // (6) Logical XNOR
assign out_anotb = a & ~b;  // (7) Logical AND-NOT (a AND NOT b)

endmodule // Step 4: End of Module