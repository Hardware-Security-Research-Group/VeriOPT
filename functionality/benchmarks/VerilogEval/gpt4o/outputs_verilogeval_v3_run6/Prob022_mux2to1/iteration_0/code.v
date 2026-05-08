// TopModule: A 1-bit wide, 2-to-1 multiplexer

module TopModule (
    input  a,    // Input a
    input  b,    // Input b
    input  sel,  // Select signal
    output out   // Output of the multiplexer
);

// Step 3: Assign Statement
// Implement the multiplexer logic using the assign statement
// If sel is 0, out is a
// If sel is 1, out is b
assign out = (sel) ? b : a;

endmodule