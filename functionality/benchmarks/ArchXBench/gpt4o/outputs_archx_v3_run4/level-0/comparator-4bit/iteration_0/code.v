// Step 1: Module Declaration
module comparator_4bit(
    input [3:0] a,    // First 4-bit input
    input [3:0] b,    // Second 4-bit input
    output reg gt,    // Output '1' if a > b
    output reg eq,    // Output '1' if a == b
    output reg lt     // Output '1' if a < b
);

// Step 2: Compare Inputs using combinational logic
always @(*) begin
    // Step 3: Determine Outputs
    if (a > b) begin
        // Greater Than Logic
        gt = 1'b1;
        eq = 1'b0;
        lt = 1'b0;
    end else if (a == b) begin
        // Equal Logic
        gt = 1'b0;
        eq = 1'b1;
        lt = 1'b0;
    end else begin
        // Less Than Logic
        gt = 1'b0;
        eq = 1'b0;
        lt = 1'b1;
    end
end

// Step 4: Ensure Mutual Exclusivity - Achieved through the above if-else structure

endmodule