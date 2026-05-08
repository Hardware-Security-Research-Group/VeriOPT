// Verilog code for a 4-bit comparator
module comparator_4bit(
    input [3:0] a,   // First 4-bit input
    input [3:0] b,   // Second 4-bit input
    output gt,       // Output '1' if a > b
    output eq,       // Output '1' if a == b
    output lt        // Output '1' if a < b
);

    // Step 1: Declare the module with specified input and output ports
    // (Already done in the module declaration)

    // Step 2: Compare Bits
    // Use combinational logic to compare each corresponding bit of a and b

    // Step 3: Determine Output Logic
    // Calculate if a is greater than b
    assign gt = (a > b);
    
    // Calculate if a is equal to b
    assign eq = (a == b);
    
    // Calculate if a is less than b
    assign lt = (a < b);

    // Step 4: Ensure Mutual Exclusivity
    // The above logic ensures mutual exclusivity as the conditions are distinct
    // and non-overlapping.

    // Step 5: Implement the Logic
    // The logic is implemented using direct logical expressions as shown above

endmodule