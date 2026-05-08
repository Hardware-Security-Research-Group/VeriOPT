module comparator_4bit(input [3:0] a, input [3:0] b, output gt, output eq, output lt);

// Step 1.1: Define the module and ports
// (already defined in the module declaration)

// Step 1.2-1.3: Input and output ports are already defined in the module declaration

// Step 2.1: Compare the inputs using a combination of logical operators
// Step 2.2: Use a case statement or if-else statements to determine the relationship between a and b
// Step 3.1: Assign the output signals based on the comparison result
// Step 3.2: Ensure that the output signals are mutually exclusive
// Step 4.1: Implement the logic for comparing a and b using bitwise operations or arithmetic operations
// Step 4.2: Use logical operators to combine the comparison results and assign the output signals
always @(*) begin
    // Step 2.1-2.2: Compare the inputs using if-else statements
    if (a > b) begin
        // Step 3.1-3.2: Assign the output signals
        gt = 1'b1; // a is greater than b
        eq = 1'b0;
        lt = 1'b0;
    end else if (a == b) begin
        // Step 3.1-3.2: Assign the output signals
        gt = 1'b0;
        eq = 1'b1; // a is equal to b
        lt = 1'b0;
    end else begin
        // Step 3.1-3.2: Assign the output signals
        gt = 1'b0;
        eq = 1'b0;
        lt = 1'b1; // a is less than b
    end
end

endmodule