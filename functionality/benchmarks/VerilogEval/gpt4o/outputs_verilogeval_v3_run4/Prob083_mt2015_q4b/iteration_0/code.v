// Step 1: Declare the module with specified input and output ports
module TopModule (
    input x,   // Input signal x
    input y,   // Input signal y
    output z   // Output signal z
);

// Step 2: Implement the logic equation for z
// z is 1 when both x and y are equal (either both 0 or both 1)
assign z = (x == y);

// Step 3: End the module
endmodule