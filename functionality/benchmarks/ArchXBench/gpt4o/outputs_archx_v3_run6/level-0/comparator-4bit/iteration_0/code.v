// Step 1: Declare the module
module comparator_4bit(
    input [3:0] a, // First 4-bit input
    input [3:0] b, // Second 4-bit input
    output reg gt, // Output high if a > b
    output reg eq, // Output high if a == b
    output reg lt  // Output high if a < b
);

// Step 2: Implement the combinational logic using an always block
always @(*) begin
    // Step 3: Use logical operators to determine the relationship between a and b
    gt = (a > b);  // Greater than check
    eq = (a == b); // Equal check
    lt = (a < b);  // Less than check
    // Step 4: Ensure outputs are mutually exclusive
    // By the nature of these operations, only one of gt, eq, lt can be '1' at any time
end

endmodule