module ring_counter4 (
    input clk,    // Clock input
    input rst,    // Synchronous reset (active high)
    output [3:0] q // Output vector representing internal state
);

// Register to hold the current state of the ring counter
reg [3:0] q_reg;

// Step 3: Implement synchronous reset and state progression logic
always @(posedge clk) begin
    if (rst) begin
        // Step 2: Initialize the register to 4'b0001 on reset
        q_reg <= 4'b0001;
    end else begin
        // Step 4: Shift the register left and wrap the MSB to LSB
        q_reg <= {q_reg[2:0], q_reg[3]};
    end
end

// Step 5: Assign the register to the output
assign q = q_reg;

endmodule