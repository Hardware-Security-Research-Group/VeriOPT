// Step 1: Define the module and its ports
// Fix: Declare gt, eq, and lt as output reg instead of output wire
module comparator_4bit(input [3:0] a, input [3:0] b, output reg gt, output reg eq, output reg lt);

    // Step 2: Determine the comparison logic
    // Compare a and b using logic expressions
    // The comparison logic should consider all possible cases
    // We will use a manual bit-by-bit comparison approach
    // This approach will allow us to explicitly handle each bit position

    // Step 3: Implement the comparison logic
    // Use bitwise comparison to compare a and b
    // For each bit position, compare the corresponding bits of a and b
    // Fix: Simplify the comparison logic using if-else statements
    always @(*) begin
        // Initialize the output signals to 0
        // Fix: Assign default values to gt, eq, and lt
        gt = 1'b0;
        eq = 1'b0;
        lt = 1'b0;

        // Compare a and b
        // Fix: Use if-else statements to simplify the comparison logic
        if (a > b) begin
            // If a is greater than b, then gt should be 1
            gt = 1'b1;
        end else if (a == b) begin
            // If a is equal to b, then eq should be 1
            eq = 1'b1;
        end else begin
            // If a is less than b, then lt should be 1
            lt = 1'b1;
        end
    end

    // Step 4: Ensure output values are mutually exclusive
    // We will use a priority encoder to ensure that only one output signal is asserted at a time
    // Fix: The if-else statements in Step 3 ensure that only one output signal is asserted at a time

    // Step 5: No additional code is needed, the above implementation is complete

endmodule