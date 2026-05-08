// Step 1: Declare the module and its ports
module TopModule(
    input [99:0] a,   // 100-bit input a
    input [99:0] b,   // 100-bit input b
    input sel,        // 1-bit selector input
    output [99:0] out // 100-bit output
);

// Step 2: Implement the multiplexer logic
// Use a conditional operator to select between inputs a and b based on sel
assign out = sel ? b : a; // If sel is 1, output b; if sel is 0, output a

// Step 4: Properly close the module
endmodule