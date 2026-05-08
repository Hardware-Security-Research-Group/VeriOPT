module TopModule (
    input        sel,       // Select signal
    input  [7:0] a,         // 8-bit input a
    input  [7:0] b,         // 8-bit input b
    output [7:0] out        // 8-bit output to match inputs a and b
);

    // Fix: Corrected mux logic to select between inputs 'a' and 'b' based on 'sel'
    // Explanation of logic:
    // If sel is 1, output 'b'.
    // If sel is 0, output 'a'.
    assign out = sel ? b : a;

endmodule