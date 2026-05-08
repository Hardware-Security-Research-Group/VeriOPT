// Step 1: Module Declaration
module TopModule (
    input [99:0] a,    // 100-bit input 'a'
    input [99:0] b,    // 100-bit input 'b'
    input sel,         // 1-bit input 'sel'
    output [99:0] out  // 100-bit output 'out'
);

// Step 2: Internal Logic
// Implementing the 2-to-1 multiplexer logic
// Step 3: Output Assignment
assign out = sel ? b : a; // If sel=1, choose 'b', else choose 'a'

endmodule