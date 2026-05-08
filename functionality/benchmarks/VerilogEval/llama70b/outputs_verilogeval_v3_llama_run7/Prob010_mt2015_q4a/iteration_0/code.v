// Step 1: Declare the module TopModule
module TopModule(
    // Step 1.1: Declare the input ports x and y
    input x,
    input y,
    // Step 1.2: Declare the output port z
    output z
);

    // Step 2: Implement the boolean function
    // Step 2.1: Calculate the XOR of x and y using the XOR operator (^)
    wire xor_result;
    assign xor_result = x ^ y; // Implementing the XOR operation

    // Step 2.2: Calculate the AND of the XOR result and x using the AND operator (&)
    // Step 2.3: Assign the result to the output port z
    assign z = xor_result & x; // Implementing the AND operation and assigning to z

    // No need for additional steps as the functionality is implemented using continuous assignments

endmodule