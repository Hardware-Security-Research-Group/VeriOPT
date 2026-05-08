// Step 1: Module Declaration
module TopModule (
    input a,     // Input port 'a'
    input b,     // Input port 'b'
    input sel,   // Input port 'sel'
    output out   // Output port 'out'
);

// Step 2: Multiplexer Logic and Step 3: Output Assignment
// Implementing the multiplexer logic using conditional operator
// If sel is 0, out = a; If sel is 1, out = b
assign out = (sel == 1'b0) ? a : b;

endmodule