// Top-level module named 'TopModule'
module TopModule(
    input  [99:0] a,    // Step 2: Define 100-bit input port 'a'
    input  [99:0] b,    // Step 2: Define 100-bit input port 'b'
    input         sel,  // Step 2: Define 1-bit input port 'sel'
    output [99:0] out   // Step 2: Define 100-bit output port 'out'
);

// Step 3: Implement the multiplexer logic
// Use a conditional (ternary) operator to select between 'a' and 'b'
// Assign the selected input to the output 'out'
assign out = sel ? b : a;

endmodule