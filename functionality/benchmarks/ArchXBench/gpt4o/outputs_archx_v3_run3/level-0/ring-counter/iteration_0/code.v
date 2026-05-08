// Module Declaration
module ring_counter4 (
    input clk,      // Clock input
    input rst,      // Synchronous reset (active high)
    output reg [3:0] q // Output vector representing internal state
);

// Step 2: Register Initialization
initial begin
    q = 4'b0001; // Initialize q to the one-hot state 0001
end

// Step 3: Synchronous Reset Logic and Step 4: State Transition Logic
always @(posedge clk) begin
    if (rst) begin
        // Synchronous reset logic: Reset the state to 0001
        q <= 4'b0001;
    end else begin
        // State transition logic: Shift the register left and wrap around
        q <= {q[2:0], q[3]};
    end
end

// Step 5: Output Assignment
// The output assignment is inherently handled by the q register.

endmodule