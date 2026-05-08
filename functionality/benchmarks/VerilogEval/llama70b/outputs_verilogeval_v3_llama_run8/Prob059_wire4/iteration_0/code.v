// Implementation Step 1: Module Declaration
// Step 1a: Declare the module name as 'TopModule'
// Step 1b: Specify the input ports 'a', 'b', and 'c'
// Step 1c: Specify the output ports 'w', 'x', 'y', and 'z'
module TopModule (
    input  a,  // Input port 'a'
    input  b,  // Input port 'b'
    input  c,  // Input port 'c'
    output w,  // Output port 'w'
    output x,  // Output port 'x'
    output y,  // Output port 'y'
    output z   // Output port 'z'
);

// Implementation Step 2: Wiring Connections
// Step 2a: Connect input 'a' to output 'w'
assign w = a;  // Wiring connection: a -> w
// Step 2b: Connect input 'b' to output 'x'
assign x = b;  // Wiring connection: b -> x
// Step 2c: Connect input 'b' to output 'y'
assign y = b;  // Wiring connection: b -> y
// Step 2d: Connect input 'c' to output 'z'
assign z = c;  // Wiring connection: c -> z

endmodule