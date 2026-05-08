// Step 1: Define the module and its ports
module comparator_4bit(input [3:0] a, input [3:0] b, output gt, output eq, output lt);

    // Step 2: Determine the comparison logic
    // We can use the following logic to compare a and b:
    // - gt is 1 if a is greater than b.
    // - eq is 1 if a is equal to b.
    // - lt is 1 if a is less than b.

    // Step 3: Implement the comparison logic
    // We can use the following Verilog code to compare a and b:
    assign gt = (a > b); // gt is 1 if a is greater than b
    assign eq = (a == b); // eq is 1 if a is equal to b
    assign lt = (a < b); // lt is 1 if a is less than b

    // Step 4: Assign output values with mutual exclusivity
    // The above code ensures that the outputs are mutually exclusive
    // Since only one of the conditions can be true at a time

    // Step 5: Ensure combinational logic
    // The above code only contains combinational logic and does not use any sequential elements

endmodule