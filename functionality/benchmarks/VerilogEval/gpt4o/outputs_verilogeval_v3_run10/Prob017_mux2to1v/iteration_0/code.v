module TopModule (
    input  [99:0] a,  // Step 1: Declare 100-bit input 'a'
    input  [99:0] b,  // Step 1: Declare 100-bit input 'b'
    input         sel, // Step 1: Declare 1-bit input 'sel'
    output [99:0] out  // Step 1: Declare 100-bit output 'out'
);

// Step 2: Implement the multiplexer logic
// Use a conditional operator to choose between 'a' and 'b' based on 'sel'
// If 'sel' is 0, 'out' should be 'a'; if 'sel' is 1, 'out' should be 'b'
assign out = sel ? b : a;

endmodule