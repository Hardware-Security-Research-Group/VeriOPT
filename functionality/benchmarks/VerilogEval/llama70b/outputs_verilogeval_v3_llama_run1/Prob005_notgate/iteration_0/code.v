module TopModule(
    input in,
    output out
);
    // Step 1: Declare the module
    // The module is declared above with the specified interface.
    
    // Step 2: Implement the NOT gate logic
    // Use a simple assignment statement to implement the NOT gate logic:
    assign out = ~in; // out = ~in (where ~ is the bitwise NOT operator)
    
    // Step 3: Write the module code
    // The module code is written above using the implementation steps.
endmodule