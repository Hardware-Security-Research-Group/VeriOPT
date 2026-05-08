module TopModule (
    input a,  // Input port a
    input b,  // Input port b
    input c,  // Input port c
    output w, // Output port w
    output x, // Output port x
    output y, // Output port y
    output z  // Output port z
);

// Step 1: Module Declaration
// 1a: Module declared as TopModule with specified input and output ports

// Step 2: Wire Connections
// 2a: Connect input 'a' to output 'w'
assign w = a;

// 2b: Connect input 'b' to output 'x'
assign x = b;

// 2c: Connect input 'b' to output 'y'
assign y = b;

// 2d: Connect input 'c' to output 'z'
assign z = c;

endmodule