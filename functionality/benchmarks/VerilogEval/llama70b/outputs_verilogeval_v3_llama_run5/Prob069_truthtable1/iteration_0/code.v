// Step 1: Define the module interface for TopModule
module TopModule(
    // Input ports
    input x3,
    input x2,
    input x1,
    // Output port
    output f
);

// Step 2-5: Implement the logic expression for f
// From the truth table, we can see that the output signal f is 1 when:
// - x2 is 1 and x1 is 1 (regardless of x3)
// - x2 is 1 and x1 is 0 and x3 is 0
// - x2 is 0 and x1 is 1 and x3 is 1
// We can write the logic expression for f as:
// f = x2 + x1*x3
// This expression can be implemented directly in Verilog code

// Step 6: Write the module code
assign f = (x2) || (x1 && x3);

endmodule