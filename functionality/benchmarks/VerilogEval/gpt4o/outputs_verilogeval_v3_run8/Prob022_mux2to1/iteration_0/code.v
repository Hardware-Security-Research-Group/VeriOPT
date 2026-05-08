// Step 1: Declare the module 'TopModule' with specified input and output ports
module TopModule(
    input a,       // Input 'a'
    input b,       // Input 'b'
    input sel,     // Input 'sel' (select signal)
    output out     // Output 'out'
);

// Step 2: Implement the multiplexer logic
// Use a continuous assignment to select between 'a' and 'b' based on 'sel'
assign out = (sel == 1'b0) ? a : b;

endmodule