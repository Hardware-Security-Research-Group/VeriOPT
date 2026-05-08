// Step 1: Declare the module
module TopModule(
    // Input port: in (1-bit)
    input in,
    // Output port: out (1-bit)
    output out
);

    // Step 2: Implement the NOT gate logic
    // Use a simple assignment statement to implement the NOT gate logic:
    // out = ~in (where ~ is the bitwise NOT operator)
    assign out = ~in; // Implementing the NOT gate logic

    // Step 3: Write the module code
    // The above assign statement completes the module code

endmodule