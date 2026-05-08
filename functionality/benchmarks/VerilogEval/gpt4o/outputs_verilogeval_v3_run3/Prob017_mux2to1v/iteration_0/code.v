module TopModule(
    input [99:0] a,      // 100-bit input a
    input [99:0] b,      // 100-bit input b
    input sel,           // 1-bit selection input
    output [99:0] out    // 100-bit output
);

// Step 2: Multiplexer Logic
// Implement the 2-to-1 multiplexer logic
// Step 3: Continuous Assignment
// Use the ternary operator to assign output based on sel
assign out = sel ? b : a; // If sel=1, choose b, otherwise choose a

endmodule