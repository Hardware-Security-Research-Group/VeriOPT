module JC_counter(
    input clk,
    input rst_n,
    output reg [63:0] Q
);

// Step 1: Module Declaration
// Module name: JC_counter, input ports: clk, rst_n, output port: Q

// Step 2: Internal Signal Declaration
reg [63:0] Q_reg; // Internal signal to store the current count value
// Initialize Q_reg to 0

// Step 3: Reset Logic
// Implement the reset logic to set Q_reg to 0 when the reset signal rst_n is low
always @(posedge clk or negedge rst_n) begin
    if (~rst_n) begin
        // Reset logic: set Q_reg to 0 when reset signal is low
        Q_reg <= 64'd0;
    end else begin
        // Counter update logic
        // Step 4: Check the least significant bit of Q_reg (Q[0]) to determine whether to increment or decrement the counter
        if (Q_reg[0] == 0) begin
            // Increment counter: shift the current value (Q[63:1]) to the right and append a 1 at the most significant bit position
            Q_reg <= {1'b1, Q_reg[63:1]};
        end else begin
            // Decrement counter: shift the current value (Q[63:1]) to the right and append a 0 at the most significant bit position
            Q_reg <= {1'b0, Q_reg[63:1]};
        end
    end
end

// Step 5: Output Assignment
// Assign the updated value of Q_reg to the output port Q
assign Q = Q_reg;

endmodule