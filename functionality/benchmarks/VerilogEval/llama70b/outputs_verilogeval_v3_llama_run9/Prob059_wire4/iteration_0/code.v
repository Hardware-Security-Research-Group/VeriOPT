module TopModule(
    input  a,
    input  b,
    input  c,
    output reg w,
    output reg x,
    output reg y,
    output reg z
);

// Step 1: Declare the module (already done above)

// Step 2: Declare the output signals (already done above)

// Step 3: Assign output signals
// Step 3.1: Assign a to w
// a -> w
assign w = a; // Assign the value of input signal a to output signal w

// Step 3.2: Assign b to x
// b -> x
assign x = b; // Assign the value of input signal b to output signal x

// Step 3.3: Assign b to y
// b -> y
assign y = b; // Assign the value of input signal b to output signal y

// Step 3.4: Assign c to z
// c -> z
assign z = c; // Assign the value of input signal c to output signal z

// Step 4: Combine the assignments (not needed in this case, as we used assign statements)

endmodule