// Step 1: Define the module and its ports
module comparator_4bit(input [3:0] a, input [3:0] b, output gt, output eq, output lt);

    // Step 2: Determine the comparison logic
    // We will use logical operators to compare a and b

    // Step 3: Implement the comparison logic
    // We will use the following logic:
    // gt = 1 if a > b
    // eq = 1 if a == b
    // lt = 1 if a < b
    assign gt = (a > b);  // Step 3: Assign gt if a is greater than b
    assign eq = (a == b);  // Step 3: Assign eq if a is equal to b
    assign lt = (a < b);  // Step 3: Assign lt if a is less than b

    // Step 4: Ensure combinational logic
    // The above assignments are purely combinational, so this step is satisfied

    // Step 5: Review and refine the implementation
    // The implementation is straightforward and efficient, so no refinement is needed

endmodule