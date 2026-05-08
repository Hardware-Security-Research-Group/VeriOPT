// Step 1: Module Declaration
module TopModule(
    input  [99:0] a,    // 100-bit input vector a
    input  [99:0] b,    // 100-bit input vector b
    input  sel,         // 1-bit input selection signal
    output [99:0] out   // 100-bit output vector
);

// Step 2: Multiplexer Logic
// Use the conditional operator to choose between input a and b based on sel
assign out = sel ? b : a;

// Step 3: End Module
endmodule