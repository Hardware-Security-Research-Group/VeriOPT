// Step 1: Define the Module
module comparator_4bit(
    input [3:0] a,   // First 4-bit input
    input [3:0] b,   // Second 4-bit input
    output gt,       // Output '1' if a > b
    output eq,       // Output '1' if a == b
    output lt        // Output '1' if a < b
);

    // Step 2: Compare Bit by Bit
    // Use combinational logic to evaluate the relationship between a and b
    // Step 3: Ensure Mutually Exclusive Outputs
    // Make sure gt, eq, and lt are mutually exclusive outputs

    // Step 4: Implement Combinational Logic
    // Assign outputs using continuous assignment statements

    // Greater than logic
    assign gt = (a > b) ? 1'b1 : 1'b0;  // If a is greater than b, gt is 1

    // Equal to logic
    assign eq = (a == b) ? 1'b1 : 1'b0; // If a is equal to b, eq is 1

    // Less than logic
    assign lt = (a < b) ? 1'b1 : 1'b0;  // If a is less than b, lt is 1

endmodule