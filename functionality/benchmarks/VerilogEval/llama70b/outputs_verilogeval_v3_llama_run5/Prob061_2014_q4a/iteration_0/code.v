module TopModule(
    input clk,
    input w,
    input R,
    input E,
    input L,
    output reg Q
);

// Step 1: Declare the module and its ports
// (already done in the module declaration)

// Step 2: Determine the sequential logic
// We will use a flip-flop to store the value
reg q_reg;

// Step 3: Implement the load logic
// If L is asserted, load the value R into the module
// Step 4: Implement the shift logic
// If E is asserted, shift the value from the previous stage (w) into the module
always @(posedge clk) begin
    // Step 5: Combine the load and shift logic
    if (L) begin
        // Load the value R into the module
        q_reg <= R;
    end else if (E) begin
        // Shift the value from the previous stage (w) into the module
        q_reg <= w;
    end
end

// Step 6: Assign the output
// Assign the output Q to the value stored in the module
always @(*) begin
    Q = q_reg;
end

endmodule