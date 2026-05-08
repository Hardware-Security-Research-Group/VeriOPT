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

    // Step 2: Implement Logic Gates

    // (1) out_and: a AND b
    assign out_and = a & b;

    // (2) out_or: a OR b
    assign out_or = a | b;

    // (3) out_xor: a XOR b
    assign out_xor = a ^ b;

    // (4) out_nand: a NAND b
    assign out_nand = ~(a & b);

    // (5) out_nor: a NOR b
    assign out_nor = ~(a | b);

    // (6) out_xnor: a XNOR b
    assign out_xnor = ~(a ^ b);

    // (7) out_anotb: a AND NOT b
    assign out_anotb = a & ~b;

endmodule