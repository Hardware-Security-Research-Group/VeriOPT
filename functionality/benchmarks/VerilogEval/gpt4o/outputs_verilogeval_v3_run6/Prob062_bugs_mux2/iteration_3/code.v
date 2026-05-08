module TopModule (
    input        sel,
    input  [7:0] a,
    input  [7:0] b,
    output [7:0] out  // Fix: Change output back to 8 bits wide to match inputs
);

    // Correct the multiplexer logic
    // Fix: Output the full 8-bit vector based on the sel signal
    assign out = sel ? b : a;  // Correct logic for 8-bit 2-to-1 MUX

endmodule