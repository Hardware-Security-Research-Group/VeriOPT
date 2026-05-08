// Step 1: Declare the module and ports
module TopModule (
    input x,  // Input port x
    input y,  // Input port y
    output z  // Output port z
);

// Step 2: Implement the boolean function
// z = (x ^ y) & x
assign z = (x ^ y) & x;  // Perform XOR on x and y, then AND with x

endmodule