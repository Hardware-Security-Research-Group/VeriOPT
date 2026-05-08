// Step 1: Module Declaration
module TopModule (
    input        sel,     // Selector input
    input  [7:0] a,       // 8-bit input 'a'
    input  [7:0] b,       // 8-bit input 'b'
    output [7:0] out      // Step 2: Declare 'out' as an 8-bit output
);

// Step 3: Logic Implementation
// Use the conditional operator to select between 'a' and 'b' based on 'sel'
assign out = sel ? b : a;

endmodule