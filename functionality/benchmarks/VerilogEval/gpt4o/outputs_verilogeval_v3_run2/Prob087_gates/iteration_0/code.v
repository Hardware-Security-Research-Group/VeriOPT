// Define the TopModule with specified input and output ports
module TopModule (
    input wire a,        // Input port a
    input wire b,        // Input port b
    output wire out_and, // Output for AND operation
    output wire out_or,  // Output for OR operation
    output wire out_xor, // Output for XOR operation
    output wire out_nand, // Output for NAND operation
    output wire out_nor,  // Output for NOR operation
    output wire out_xnor, // Output for XNOR operation
    output wire out_anotb // Output for A AND NOT B operation
);

    // Step 2: Implement Logic Gates

    // Implement AND operation
    assign out_and = a & b; // out_and is the result of a AND b

    // Implement OR operation
    assign out_or = a | b;  // out_or is the result of a OR b

    // Implement XOR operation
    assign out_xor = a ^ b; // out_xor is the result of a XOR b

    // Implement NAND operation
    assign out_nand = ~(a & b); // out_nand is the result of a NAND b

    // Implement NOR operation
    assign out_nor = ~(a | b);  // out_nor is the result of a NOR b

    // Implement XNOR operation
    assign out_xnor = a ~^ b;   // out_xnor is the result of a XNOR b

    // Implement AND-NOT operation
    assign out_anotb = a & ~b;  // out_anotb is the result of a AND NOT b

endmodule