// Implementation Step 1: Module Declaration
module comparator_4bit(input [3:0] a, input [3:0] b, output gt, output eq, output lt);

    // Implementation Step 2: Comparison Logic
    // Compare the input values a and b using a combination of logical operations
    // Determine the conditions under which a is greater than, equal to, or less than b
    // Implementation Step 3: Output Assignment
    // Assign the output signals gt, eq, and lt based on the comparison results
    // Ensure that the output signals are mutually exclusive, meaning only one signal can be active at a time
    assign gt = (a > b) ? 1'b1 : 1'b0; // Implementation Step 4: Comparison Logic using logical operations
    assign eq = (a == b) ? 1'b1 : 1'b0; // Implementation Step 4: Comparison Logic using logical operations
    assign lt = (a < b) ? 1'b1 : 1'b0; // Implementation Step 4: Comparison Logic using logical operations

    // Implementation Step 5: Ensuring Mutual Exclusivity
    // Verify that the output signals gt, eq, and lt are mutually exclusive
    // Ensure that only one of the output signals is asserted at a time
    // This is inherently ensured by the comparison logic and output assignment

endmodule