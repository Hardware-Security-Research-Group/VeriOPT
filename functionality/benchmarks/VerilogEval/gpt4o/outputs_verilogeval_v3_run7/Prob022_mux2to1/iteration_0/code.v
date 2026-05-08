module TopModule (
    input a,     // Input signal a
    input b,     // Input signal b
    input sel,   // Select signal
    output out   // Output signal
);

// Step 2: Multiplexer Logic
// Implement a 2-to-1 multiplexer using conditional operator
assign out = sel ? b : a; // If sel is 1, choose b; if sel is 0, choose a

endmodule