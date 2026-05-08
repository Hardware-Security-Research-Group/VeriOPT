module TopModule(
    input clk,    // Clock input
    input a,      // Control input
    output reg [2:0] q // 3-bit output
);

// Initialize q_reg to 0 to ensure a known starting state
reg [2:0] q_reg = 3'b000; // Register to hold the current state of q

// Implement the sequential logic
always @(posedge clk) begin
    // Implement control logic for q
    if (a == 1'b0) begin
        // Fix: Increment q_reg when a is 0
        if (q_reg == 3'b111) begin
            // Fix: Implement wrap-around logic
            q_reg <= 3'b000; // Wrap around to 0 after reaching 7 (3'b111)
        end else begin
            q_reg <= q_reg + 1'b1; // Increment q_reg
        end
    end
    // No else needed because q_reg holds its value when a is 1
end

// Assign the output
assign q = q_reg;

endmodule