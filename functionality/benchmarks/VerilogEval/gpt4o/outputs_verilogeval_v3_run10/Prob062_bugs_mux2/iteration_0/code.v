module TopModule (
    input        sel,     // Step 1: Declare the 1-bit select input
    input  [7:0] a,       // Step 1: Declare the 8-bit input a
    input  [7:0] b,       // Step 1: Declare the 8-bit input b
    output [7:0] out      // Step 1: Declare the 8-bit output
);

    // Step 3: Implement the correct 2-to-1 multiplexer logic
    // Use the ternary operator to select between inputs a and b based on sel
    assign out = sel ? b : a;

endmodule