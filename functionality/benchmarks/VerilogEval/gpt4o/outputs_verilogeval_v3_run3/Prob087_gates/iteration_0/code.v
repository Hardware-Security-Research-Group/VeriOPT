// Implementation of the TopModule with various logic gate operations
module TopModule (
    input a,          // Input port 'a'
    input b,          // Input port 'b'
    output out_and,   // Output port for AND operation
    output out_or,    // Output port for OR operation
    output out_xor,   // Output port for XOR operation
    output out_nand,  // Output port for NAND operation
    output out_nor,   // Output port for NOR operation
    output out_xnor,  // Output port for XNOR operation
    output out_anotb  // Output port for AND-NOT operation
);

    // Step 2: Implement AND operation
    assign out_and = a & b;

    // Step 3: Implement OR operation
    assign out_or = a | b;

    // Step 4: Implement XOR operation
    assign out_xor = a ^ b;

    // Step 5: Implement NAND operation
    assign out_nand = ~(a & b);

    // Step 6: Implement NOR operation
    assign out_nor = ~(a | b);

    // Step 7: Implement XNOR operation
    assign out_xnor = ~(a ^ b);

    // Step 8: Implement AND-NOT operation
    assign out_anotb = a & ~b;

endmodule