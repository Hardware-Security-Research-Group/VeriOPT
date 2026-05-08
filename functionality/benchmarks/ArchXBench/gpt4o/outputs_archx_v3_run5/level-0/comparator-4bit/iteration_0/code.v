// Step1: Declare the Module
module comparator_4bit(
    input [3:0] a, // First 4-bit input
    input [3:0] b, // Second 4-bit input
    output gt,     // Output '1' if a > b
    output eq,     // Output '1' if a == b
    output lt      // Output '1' if a < b
);

// Step2: Initialize the Output Logic
// Using combinational logic to determine the relationship between 'a' and 'b'

// Step3: Implement Comparison Logic

// Equality Check: Check if a is equal to b
assign eq = (a == b);

// Greater Than Check: Check if a is greater than b
assign gt = (a > b);

// Less Than Check: Check if a is less than b
assign lt = (a < b);

// Step4: Ensure Mutually Exclusive Outputs
// The logic ensures that only one of gt, eq, or lt can be true at any given time

endmodule