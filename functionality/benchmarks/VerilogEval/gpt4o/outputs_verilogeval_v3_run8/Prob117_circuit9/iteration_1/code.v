module TopModule(
    input clk,    // Clock input
    input a,      // Control input
    output reg [2:0] q // 3-bit output
);

// Step 2: Declare necessary registers
// Fix: Initialize q_reg to 0 to ensure a known starting state
reg [2:0] q_reg = 3'b000; // Register to hold the current state of q

// Step 3: Implement the sequential logic
always @(posedge clk) begin
    // Step 4: Implement control logic for q
    if (a == 1'b0) begin
        // When a is 0, increment q_reg
        // Fix: Include wrap-around logic within the increment condition
        if (q_reg == 3'b111) begin
            // Step 5: Implement wrap-around logic
            q_reg <= 3'b000; // Wrap around to 0 after reaching 7 (3'b111)
        end else begin
            q_reg <= q_reg + 1'b1; // Increment q_reg
        end
    end
    // No else needed because q_reg holds its value when a is 1
end

// Step 6: Assign the output
assign q = q_reg;

endmodule