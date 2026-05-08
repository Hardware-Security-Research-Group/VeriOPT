// Step 1: Module Declaration
module TopModule(
    input a,       // Input port a
    input b,       // Input port b
    output out_and,    // Output port for AND operation
    output out_or,     // Output port for OR operation
    output out_xor,    // Output port for XOR operation
    output out_nand,   // Output port for NAND operation
    output out_nor,    // Output port for NOR operation
    output out_xnor,   // Output port for XNOR operation
    output out_anotb   // Output port for A AND NOT B operation
);

    // Step 2: Implement Logic Gates

    // (1) AND gate: out_and = a AND b
    assign out_and = a & b;

    // (2) OR gate: out_or = a OR b
    assign out_or = a | b;

    // (3) XOR gate: out_xor = a XOR b
    assign out_xor = a ^ b;

    // (4) NAND gate: out_nand = a NAND b
    assign out_nand = ~(a & b);

    // (5) NOR gate: out_nor = a NOR b
    assign out_nor = ~(a | b);

    // (6) XNOR gate: out_xnor = a XNOR b
    assign out_xnor = ~(a ^ b);

    // (7) A AND NOT B: out_anotb = a AND (NOT b)
    assign out_anotb = a & ~b;

    // Step 4: End Module Declaration
endmodule