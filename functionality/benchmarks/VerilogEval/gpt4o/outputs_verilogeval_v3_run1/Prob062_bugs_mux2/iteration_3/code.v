module TopModule (
    input        sel,      // Selector input
    input  [7:0] a,        // 8-bit input 'a'
    input  [7:0] b,        // 8-bit input 'b'
    output [7:0] out       // Corrected: 8-bit output 'out'
);

// Fix: Use the conditional operator to select the entire 8-bit vector between 'a' and 'b' based on 'sel'
// This ensures the correct functionality of a 2-to-1 multiplexer
assign out = sel ? b : a;

endmodule