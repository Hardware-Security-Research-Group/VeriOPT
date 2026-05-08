// Implementation of a 4-bit Ring Counter

module ring_counter4 (
    input clk,      // Clock input
    input rst,      // Synchronous reset (active high)
    output reg [3:0] q  // Output vector representing internal state
);

    // Step 2: Register Initialization
    // Declare a 4-bit register 'q' to hold the current state of the ring counter.
    // Initialize 'q' to 4'b0001 to ensure the counter starts in the correct state after a reset.
    initial begin
        q = 4'b0001;
    end

    // Step 3: Synchronous Logic Implementation
    // Use an 'always' block triggered on the positive edge of 'clk' for synchronous logic.
    always @(posedge clk) begin
        // Check if the 'rst' signal is high.
        if (rst) begin
            // If 'rst' is high, reset the register 'q' to the initial state 4'b0001.
            q <= 4'b0001;
        end else begin
            // If 'rst' is low, perform the ring counter logic.
            // Shift the bits of 'q' to the left by one position.
            // Wrap around the MSB to the LSB.
            q <= {q[2:0], q[3]};
        end
    end

    // Step 5: Output Assignment
    // The value of the register 'q' is directly assigned to the output port 'q'.
    // This is achieved through the non-blocking assignment in the always block.
    
endmodule