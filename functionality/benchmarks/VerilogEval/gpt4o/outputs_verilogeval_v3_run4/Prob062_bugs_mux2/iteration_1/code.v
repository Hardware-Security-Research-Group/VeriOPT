module TopModule (
    input        sel,    // Declare sel as a 1-bit input
    input  [7:0] a,      // Declare a as an 8-bit input
    input  [7:0] b,      // Declare b as an 8-bit input
    output [7:0] out     // Correct the declaration of out to be an 8-bit output
);

    // Implement the multiplexer logic using bitwise operations
    // For each bit in the 8-bit vector, select between a and b based on sel
    assign out = (~sel & a) | (sel & b); // Use bitwise AND and OR operations to ensure correct selection

endmodule