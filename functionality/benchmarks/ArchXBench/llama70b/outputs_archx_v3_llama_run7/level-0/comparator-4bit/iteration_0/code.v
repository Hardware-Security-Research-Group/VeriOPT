// Step 1: Declare the module and input/output ports
module comparator_4bit(input [3:0] a, input [3:0] b, output gt, output eq, output lt);

    // Step 2: Implement the comparison logic
    // Compare a and b using logical operators
    // Step 3: Ensure mutually exclusive outputs
    // Use a combination of logical operators to prevent any two outputs from being asserted simultaneously
    assign gt = (a > b) &&!(a == b) &&!(a < b);  // a is greater than b
    assign eq = (a == b) &&!(a > b) &&!(a < b);  // a is equal to b
    assign lt = (a < b) &&!(a == b) &&!(a > b);  // a is less than b

    // Alternatively, we can use the following implementation to ensure mutually exclusive outputs
    // assign gt = (a > b);
    // assign eq = (a == b);
    // assign lt = (a < b);

    // Step 4: Implement combinational logic
    // Use a combination of logical operators and bitwise operations to perform the comparisons
    // The above implementation already uses combinational logic, so no additional code is needed here

    // Step 5: Assign output values
    // Use continuous assignments to assign the output values
    // The above implementation already assigns output values, so no additional code is needed here

endmodule