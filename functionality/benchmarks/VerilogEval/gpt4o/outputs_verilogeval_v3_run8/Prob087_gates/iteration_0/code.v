// Step 1: Module Declaration
module TopModule(
    input a,            // Step 2: Input ports
    input b,            // Step 2: Input ports
    output out_and,     // Step 2: Output ports
    output out_or,      // Step 2: Output ports
    output out_xor,     // Step 2: Output ports
    output out_nand,    // Step 2: Output ports
    output out_nor,     // Step 2: Output ports
    output out_xnor,    // Step 2: Output ports
    output out_anotb    // Step 2: Output ports
);

    // Step 3: Logic Gate Implementation

    // Sub-step 3a: Implement out_and using AND gate logic
    assign out_and = a & b;

    // Sub-step 3b: Implement out_or using OR gate logic
    assign out_or = a | b;

    // Sub-step 3c: Implement out_xor using XOR gate logic
    assign out_xor = a ^ b;

    // Sub-step 3d: Implement out_nand using NAND gate logic
    assign out_nand = ~(a & b);

    // Sub-step 3e: Implement out_nor using NOR gate logic
    assign out_nor = ~(a | b);

    // Sub-step 3f: Implement out_xnor using XNOR gate logic
    assign out_xnor = ~(a ^ b);

    // Sub-step 3g: Implement out_anotb using AND-NOT logic
    assign out_anotb = a & ~b;

endmodule