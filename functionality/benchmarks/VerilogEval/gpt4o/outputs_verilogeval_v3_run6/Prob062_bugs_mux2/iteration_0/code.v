module TopModule (
    input        sel,
    input  [7:0] a,
    input  [7:0] b,
    output [7:0] out  // Step 1: Correct the output declaration to be 8 bits wide
);

    // Step 2: Implement the multiplexer logic
    // Use the sel signal to choose between inputs a and b
    // If sel is 0, select a; if sel is 1, select b
    assign out = sel ? b : a;  // Correct logic for 8-bit 2-to-1 MUX

endmodule