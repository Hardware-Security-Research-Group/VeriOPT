module TopModule(
    input a,   // Input port a
    input b,   // Input port b
    input c,   // Input port c
    output w,  // Output port w
    output x,  // Output port x
    output y,  // Output port y
    output z   // Output port z
);

// Step 3: Internal Connections
assign w = a; // Connect input a to output w
assign x = b; // Connect input b to output x
assign y = b; // Connect input b to output y
assign z = c; // Connect input c to output z

endmodule