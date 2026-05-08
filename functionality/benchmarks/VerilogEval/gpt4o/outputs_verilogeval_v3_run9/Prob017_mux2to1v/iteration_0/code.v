// Implementation of a 2-to-1 multiplexer named TopModule

// Step 1: Declare the module named TopModule
module TopModule(
    input [99:0] a,       // Step 2: Declare a 100-bit input vector 'a'
    input [99:0] b,       // Step 2: Declare a 100-bit input vector 'b'
    input sel,            // Step 2: Declare a 1-bit input 'sel'
    output [99:0] out     // Step 2: Declare a 100-bit output vector 'out'
);

// Step 3: Implement the multiplexer logic
// Use assign statement with a ternary operator to choose between 'a' and 'b'
assign out = sel ? b : a;

// Step 4: End of the module
endmodule