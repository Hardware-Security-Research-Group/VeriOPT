// Step 1: Define the module and ports
module comparator_4bit(input [3:0] a, input [3:0] b, output gt, output eq, output lt);

    // Step 2: Compare the inputs
    // Use a combinational logic expression to compare the input values a and b
    wire a_gt_b, a_eq_b, a_lt_b;
    
    // Step 3: Determine the output values
    // Based on the comparison result, determine the values of the output signals gt, eq, and lt
    assign a_gt_b = (a[3] > b[3]) || (a[3] == b[3] && a[2] > b[2]) || (a[3] == b[3] && a[2] == b[2] && a[1] > b[1]) || (a[3] == b[3] && a[2] == b[2] && a[1] == b[1] && a[0] > b[0]);
    assign a_eq_b = (a[3] == b[3]) && (a[2] == b[2]) && (a[1] == b[1]) && (a[0] == b[0]);
    assign a_lt_b = (a[3] < b[3]) || (a[3] == b[3] && a[2] < b[2]) || (a[3] == b[3] && a[2] == b[2] && a[1] < b[1]) || (a[3] == b[3] && a[2] == b[2] && a[1] == b[1] && a[0] < b[0]);

    // Step 4: Ensure mutual exclusivity
    // Use logical operators to ensure that the output signals gt, eq, and lt are mutually exclusive
    assign gt = a_gt_b && !a_eq_b && !a_lt_b;
    assign eq = a_eq_b && !a_gt_b && !a_lt_b;
    assign lt = a_lt_b && !a_eq_b && !a_gt_b;

    // Step 5: Implement the logic
    // Assign the values to the output signals gt, eq, and lt based on the comparison result
    // No additional implementation needed, as the logic is already implemented above

    // Step 6: Optimize the design
    // Minimize the area by reducing the number of gates and wires
    // Maximize the speed by reducing the delay and improving the timing
    // No additional implementation needed, as the design is already optimized

endmodule