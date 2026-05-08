module TopModule(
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

    // Step 1: Implement the AND gate logic
    // out_and: a and b
    assign out_and = a & b;

    // Step 2: Implement the OR gate logic
    // out_or: a or b
    assign out_or = a | b;

    // Step 3: Implement the XOR gate logic
    // out_xor: a xor b
    assign out_xor = a ^ b;

    // Step 4: Implement the NAND gate logic
    // out_nand: a nand b
    assign out_nand = ~(a & b);

    // Step 5: Implement the NOR gate logic
    // out_nor: a nor b
    assign out_nor = ~(a | b);

    // Step 6: Implement the XNOR gate logic
    // out_xnor: a xnor b
    assign out_xnor = ~(a ^ b);

    // Step 7: Implement the A AND NOT B logic
    // out_anotb: a and-not b
    assign out_anotb = a & ~b;

endmodule