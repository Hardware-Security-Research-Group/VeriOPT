module ring_counter4 (
    input clk,        // Clock input
    input rst,        // Synchronous reset (active high)
    output reg [3:0] q // Output vector representing internal state
);

// Step 2: Register Declaration
// Declare a 4-bit register to hold the current state of the counter.
reg [3:0] q_reg;
reg [3:0] q_next;

// Step 6: Initialize q_reg
// Initialize the register to start with state 0001.
initial begin
    q_reg = 4'b0001;
end

// Step 3: Synchronous Reset Logic
// Always block to handle synchronous reset and state updates.
always @(posedge clk) begin
    if (rst) begin
        // If reset is active, set q_reg to initial state 4'b0001.
        q_reg <= 4'b0001;
    end else begin
        // Step 4: State Transition Logic
        // Compute the next state by shifting left and wrapping the MSB to LSB.
        q_reg <= q_next;
    end
end

// Step 4: State Transition Logic (continued)
// Compute the next state of the ring counter.
always @(*) begin
    q_next = {q_reg[2:0], q_reg[3]}; // Shift left and wrap MSB to LSB.
end

// Step 5: Output Logic
// Continuously assign the value of q_reg to the output q.
assign q = q_reg;

endmodule