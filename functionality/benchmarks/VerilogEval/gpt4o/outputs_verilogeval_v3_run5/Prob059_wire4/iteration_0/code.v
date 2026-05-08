// Step 1: Module Declaration
module TopModule(
    // Step 2: Input and Output Ports Declaration
    input a,     // Input port a
    input b,     // Input port b
    input c,     // Input port c
    output w,    // Output port w
    output x,    // Output port x
    output y,    // Output port y
    output z     // Output port z
);

// Step 3: Direct Wire Connections
// Connect input 'a' directly to output 'w'
assign w = a;

// Connect input 'b' directly to output 'x'
assign x = b;

// Connect input 'b' directly to output 'y'
assign y = b;

// Connect input 'c' directly to output 'z'
assign z = c;

endmodule // End of Module