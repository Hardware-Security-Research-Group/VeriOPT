// Step 1: Define the Module Interface
module TopModule(
    input [7:0] a,  // 8-bit input port a
    input [7:0] b,  // 8-bit input port b
    input [7:0] c,  // 8-bit input port c
    input [7:0] d,  // 8-bit input port d
    output [7:0] min  // 8-bit output port min
);

// Step 2: Compare the Input Values
// Compare a with b, c, and d to find the minimum value
// We will use a combination of conditional statements to compare the input values
// Step 3: Determine the Minimum Value
// Use a combination of conditional statements to determine the minimum value
// among the four input values
always @(*) begin
    // Step 4: Implement the Logic
    // Compare a with b, c, and d to find the minimum value
    // If a is the minimum, assign it to min
    if (a <= b && a <= c && a <= d) begin
        // Assign a to min
        min = a;
    end 
    // If b is the minimum, assign it to min
    else if (b <= a && b <= c && b <= d) begin
        // Assign b to min
        min = b;
    end 
    // If c is the minimum, assign it to min
    else if (c <= a && c <= b && c <= d) begin
        // Assign c to min
        min = c;
    end 
    // If d is the minimum, assign it to min
    else begin
        // Assign d to min
        min = d;
    end
end

// Step 5: Test and Verify
// Note: This step will be performed using a testbench outside of this module
// The testbench will instantiate this module and provide input values to test its functionality

endmodule