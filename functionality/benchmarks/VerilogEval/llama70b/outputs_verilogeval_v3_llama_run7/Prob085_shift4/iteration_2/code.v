module TopModule(
    input  clk,
    input  areset,
    input  load,
    input  ena,
    input  [3:0] data,
    output [3:0] q
);

// Step 1: Module Declaration
// The module 'TopModule' is declared with the specified input and output ports.

// Step 2: Register Declaration
reg [3:0] q_reg; // 4-bit register to store the contents of the shift register

// Fix: Initialize 'q_reg' to zero at the start of the simulation.
initial begin
    q_reg <= 4'd0; // Initialize 'q_reg' to zero.
end

// Step 3: Reset Logic
// Implement the synchronous reset logic for 'q_reg' using 'areset'.
// Fix: Change the sensitivity list to only include posedge clk to make the reset logic synchronous.
always @(posedge clk) begin
    if (~areset) begin // When 'areset' is asserted (0), reset 'q_reg' to zero.
        q_reg <= 4'd0; // Reset 'q_reg' to zero.
    end else begin
        // Step 4: Load and Enable Logic
        // Implement the synchronous load logic using 'load' and 'ena'.
        // Note: 'load' has higher priority over 'ena' when both are asserted.
        if (load) begin // When 'load' is asserted (1), load 'q_reg' with 'data' instead of shifting.
            q_reg <= data; // Load 'q_reg' with 'data'.
        end else if (ena) begin // When 'ena' is asserted (1), shift 'q_reg' right.
            // Step 5: Shift Register Logic
            // Implement the right shift logic for 'q_reg' when 'ena' is asserted (1).
            q_reg <= {1'b0, q_reg[3:1]}; // q[3] becomes zero, and the contents of q[2:0] are shifted right.
        end else begin
            // Fix: Do not update the register when 'ena' is deasserted.
            // This ensures that the register retains its previous value when 'ena' is not asserted.
            q_reg <= q_reg; // Retain the previous value of 'q_reg'.
        end
    end
end

// Step 6: Output Assignment
// Assign the contents of 'q_reg' to the output 'q'.
assign q = q_reg;

endmodule