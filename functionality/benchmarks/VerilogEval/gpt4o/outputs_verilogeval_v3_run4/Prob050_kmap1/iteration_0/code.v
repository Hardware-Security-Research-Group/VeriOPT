module TopModule(
    input a,   // Input port a
    input b,   // Input port b
    input c,   // Input port c
    output out // Output port out
);

// Step 2: Implement the logic expression using an assign statement
// The expression derived from the Karnaugh map is: out = a | (b & c)
assign out = a | (b & c);

endmodule