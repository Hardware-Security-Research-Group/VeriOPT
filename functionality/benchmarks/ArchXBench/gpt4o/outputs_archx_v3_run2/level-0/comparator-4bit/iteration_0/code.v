// Step 1: Module Declaration
module comparator_4bit(
    input [3:0] a,  // Input port: First 4-bit input
    input [3:0] b,  // Input port: Second 4-bit input
    output reg gt,  // Output port: '1' if a > b
    output reg eq,  // Output port: '1' if a == b
    output reg lt   // Output port: '1' if a < b
);

// Step 3: Combinational Logic for Comparison
always @(*) begin
    // Step 3a: Determine if a is greater than b
    gt = (a > b);

    // Step 3b: Determine if a is equal to b
    eq = (a == b);
    
    // Step 3c: Determine if a is less than b
    lt = (a < b);
end

// Step 4: Ensure Outputs are Mutually Exclusive
// By nature of the comparison operators, gt, eq, and lt are mutually exclusive
// For any given pair of inputs, only one of these will be true

endmodule