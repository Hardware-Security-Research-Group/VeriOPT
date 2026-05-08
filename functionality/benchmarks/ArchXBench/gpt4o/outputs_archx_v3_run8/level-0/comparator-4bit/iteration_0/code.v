// Module definition for 4-bit comparator
module comparator_4bit(input [3:0] a, input [3:0] b, output gt, eq, lt);

    // Step 2: Implement Logic for Equality (eq)
    // Check if all corresponding bits of a and b are equal
    assign eq = (a == b);

    // Step 3: Implement Logic for Greater Than (gt)
    // Evaluate if a is greater than b by comparing from MSB to LSB
    assign gt = (a > b);

    // Step 4: Implement Logic for Less Than (lt)
    // Evaluate if a is less than b by comparing from MSB to LSB
    assign lt = (a < b);

    // Step 5: Ensure Mutually Exclusive Outputs
    // The outputs gt, eq, and lt are inherently mutually exclusive due to the logic used

endmodule