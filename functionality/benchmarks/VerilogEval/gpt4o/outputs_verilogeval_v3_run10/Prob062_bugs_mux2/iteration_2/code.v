module TopModule (
    input        sel,     // Select input for choosing between a and b
    input  [7:0] a,       // 8-bit input a
    input  [7:0] b,       // 8-bit input b
    output [7:0] out      // Fix: Ensure 8-bit output to match inputs
);

    // Fix: Implement the 8-bit 2-to-1 multiplexer logic
    // Use the ternary operator to select between inputs a and b based on sel
    assign out = sel ? b : a; // Ensure entire vector is considered

endmodule