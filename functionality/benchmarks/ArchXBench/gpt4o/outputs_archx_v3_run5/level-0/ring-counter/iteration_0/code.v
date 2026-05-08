module ring_counter4 (
    input clk,      // Clock input
    input rst,      // Synchronous reset (active high)
    output [3:0] q  // Output vector representing internal state
);

    // Internal register to hold the current state of the ring counter
    reg [3:0] q_reg;

    // Implementation Step 2: Register Initialization
    // Initialize the 4-bit register q_reg to 4'b0001 to start the sequence

    // Implementation Step 3 & 4: Synchronous Reset and Shift Logic
    always @(posedge clk) begin
        if (rst) begin
            // When rst is high, reset q_reg to 4'b0001
            q_reg <= 4'b0001;
        end else begin
            // Shift q_reg left by one position and wrap the MSB to LSB
            q_reg <= {q_reg[2:0], q_reg[3]};
        end
    end

    // Implementation Step 5: Output Assignment
    // Continuously assign the value of q_reg to the output q
    assign q = q_reg;

endmodule