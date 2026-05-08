module TopModule(
    input a,   // Input port a
    input b,   // Input port b
    input c,   // Input port c
    output out // Output port out
);

// Fix: Corrected Logic Expression based on the Karnaugh map
// The correct expression is: out = (b & ~c) | a
assign out = (b & ~c) | a;

endmodule