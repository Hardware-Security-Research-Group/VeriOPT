module ring_counter4 (
    input clk,   // Clock input
    input rst,   // Synchronous reset (active high)
    output reg [3:0] q // Output vector representing internal state
);

// Step 2: Register Initialization
// Initialize 'q' to 4'b0001 to represent the starting state.
initial begin
    q = 4'b0001;
end

// Step 3: Synchronous Logic
// Create an always block that triggers on the positive edge of 'clk'.
always @(posedge clk) begin
    // Step 4: Reset Logic
    // If 'rst' is high, reset 'q' to 4'b0001.
    if (rst) begin
        q <= 4'b0001;
    end else begin
        // Step 5: Shift and Wrap Logic
        // Shift the register left and wrap the MSB to LSB.
        q <= {q[2:0], q[3]};
    end
end

// Step 6: Output Assignment
// The output 'q' is directly connected to the internal register 'q'.
// This is already done by declaring 'q' as an output reg.

endmodule