// Step 1: Declare the Module
module TopModule (
    input a,       // Step 2: Define Input Ports
    input b,       // Step 2: Define Input Ports
    output out_and,    // Step 3: Define Output Ports
    output out_or,     // Step 3: Define Output Ports
    output out_xor,    // Step 3: Define Output Ports
    output out_nand,   // Step 3: Define Output Ports
    output out_nor,    // Step 3: Define Output Ports
    output out_xnor,   // Step 3: Define Output Ports
    output out_anotb   // Step 3: Define Output Ports
);

    // Step 4: Implement Logic Operations
    assign out_and = a & b;       // AND operation
    assign out_or = a | b;        // OR operation
    assign out_xor = a ^ b;       // XOR operation
    assign out_nand = ~(a & b);   // NAND operation
    assign out_nor = ~(a | b);    // NOR operation
    assign out_xnor = ~(a ^ b);   // XNOR operation
    assign out_anotb = a & ~b;    // AND-NOT operation

endmodule // Step 5: End Module