module TopModule (
    input a,     // Step 1: Declare input ports
    input b,
    input c,
    output out   // Step 1: Declare output port
);

// Step 2: Derive and implement the Boolean expression
// The Boolean expression is derived from the Karnaugh map:
// out = a + (b & c)

// Step 3: Implement the logic using continuous assignment
assign out = a | (b & c);

endmodule