`timescale 1ns/1ns

// Step 1: Declare the module and ports
module TopModule (
    input x,  // Input port x
    input y,  // Input port y
    output z  // Output port z
);

// Step 2: Implementing the logic using XNOR gate
// The logic derived is z = ~(x ^ y), which means z is 1 when x equals y
// Step 3: Using continuous assignment to define z
assign z = ~(x ^ y); // z is 1 when both x and y are equal, utilizing XNOR logic

endmodule