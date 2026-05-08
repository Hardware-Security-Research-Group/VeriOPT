module TopModule(
    input a,
    input b,
    input c,
    output w,
    output x,
    output y,
    output z
);

// Step 1: Declare the module and its ports
// This step is already accomplished in the module declaration above

// Step 2: Implement the wire connections
// This step is a planning step, and the actual implementation is done in the next step

// Step 3: Write the assign statements
// Implement the wire connections as specified
// a -> w
assign w = a; // Step 3: Connect a to w
// b -> x
assign x = b; // Step 3: Connect b to x
// b -> y
assign y = b; // Step 3: Connect b to y
// c -> z
assign z = c; // Step 3: Connect c to z

endmodule