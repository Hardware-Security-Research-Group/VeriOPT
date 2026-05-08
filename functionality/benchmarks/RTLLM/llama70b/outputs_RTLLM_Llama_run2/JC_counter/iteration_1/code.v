module JC_counter (
    input clk,
    input rst_n,
    output reg [63:0] Q
);

// Step 1: Declare the module and ports
// Module JC_counter with input ports clk and rst_n, and output port Q

// Step 2: Initialize the register
// Initialize a 64-bit register q_reg to store the current count value
// FIX: Renamed the internal register from Q to q_reg to avoid naming conflict
reg [63:0] q_reg;

// Step 3: Reset logic
// On the falling edge of the reset signal rst_n, set the counter value q_reg to 0
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Step 3: Reset logic: set q_reg to 0
        q_reg <= 64'd0;
    end else begin
        // Step 4: Counter update logic
        // On every rising edge of the clock signal clk, update the counter value q_reg
        if (q_reg[0] == 1'b0) begin
            // Step 4a: If q_reg[0] is 0, increment the counter: shift q_reg[63:1] to the right and append a 1
            q_reg <= {1'b1, q_reg[63:1]};
        end else begin
            // Step 4b: If q_reg[0] is 1, decrement the counter: shift q_reg[63:1] to the right and append a 0
            q_reg <= {1'b0, q_reg[63:1]};
        end
    end
end

// Step 5: Assign output
// Assign the updated counter value q_reg to the output port Q
// FIX: Added an assign statement to connect the internal register q_reg to the output port Q
assign Q = q_reg;

endmodule