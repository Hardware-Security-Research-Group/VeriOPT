module TopModule (
    input a,
    input b,
    output out_and,
    output out_or,
    output out_xor,
    output out_nand,
    output out_nor,
    output out_xnor,
    output out_anotb
);

    // Step 2: Logical Operations
    // Implement AND operation
    assign out_and = a & b;
    
    // Implement OR operation
    assign out_or = a | b;
    
    // Implement XOR operation
    assign out_xor = a ^ b;
    
    // Implement NAND operation
    assign out_nand = ~(a & b);
    
    // Implement NOR operation
    assign out_nor = ~(a | b);
    
    // Implement XNOR operation
    assign out_xnor = ~(a ^ b);
    
    // Implement A AND NOT B operation
    assign out_anotb = a & ~b;

endmodule