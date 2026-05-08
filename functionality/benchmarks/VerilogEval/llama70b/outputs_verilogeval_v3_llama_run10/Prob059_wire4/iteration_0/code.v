module TopModule(
    input  a,
    input  b,
    input  c,
    output w,
    output x,
    output y,
    output z
);

// Step 1: Declare the module (already done above)

// Step 2: Assign input values to output ports
// Step 3: Use assign statements to make the connections
// a should be connected to w
assign w = a; // assign a to w

// b should be connected to both x and y
assign x = b; // assign b to x
assign y = b; // assign b to y

// c should be connected to z
assign z = c; // assign c to z

// Step 4: No additional logic is required, so we're done!

endmodule