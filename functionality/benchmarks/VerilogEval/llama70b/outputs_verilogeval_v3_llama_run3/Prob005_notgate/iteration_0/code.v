// Step 1: Declare the module
module TopModule(
    // Input port
    input in,
    // Output port
    output out
);

// Step 2: Implement the NOT gate logic
// Use a simple assignment statement to implement the NOT gate logic
// The output (out) is the inverse of the input (in)
assign out = ~in; // This statement implements the NOT gate logic

// Step 3: No additional logic required
// Since this is a basic NOT gate, no additional logic or registers are required
// The module is now complete

endmodule