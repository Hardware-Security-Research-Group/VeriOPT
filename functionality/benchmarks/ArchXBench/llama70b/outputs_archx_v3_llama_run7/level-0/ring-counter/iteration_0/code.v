// Step 1: Define the module and its ports
module ring_counter4 (
    input clk,
    input rst,
    output [3:0] q
);

// Step 2: Initialize the internal state
reg [3:0] q_reg; // Internal state register

// Step 3: Define the D flip-flops
// We don't need to define separate D flip-flops, we can use a single reg to store the state

// Step 4: Implement the shift logic
// We will use a combination of AND, OR, and NOT gates to implement the shift logic
// However, since we are using a single reg to store the state, we can simply shift the reg left and wrap around the MSB to LSB

// Step 5: Implement the state sequence
// The state sequence is implemented by shifting the reg left and wrapping around the MSB to LSB
// We don't need to use a case statement or a combination of logic gates to implement the state sequence

// Step 6: Add the synchronous reset
// We will connect the synchronous reset (active high) to the reset input of the state register
always @(posedge clk or posedge rst) begin
    // Step 6: Add the synchronous reset
    if (rst) begin
        // Reset the internal state to 4'b0001
        q_reg <= 4'b0001;
    end else begin
        // Step 4: Implement the shift logic
        // Shift the register left and wrap around the MSB to LSB
        q_reg <= {q_reg[2:0], q_reg[3]};
    end
end

// Step 7: Connect the output
// We will connect the Q output of the state register to the output vector q[3:0]
assign q = q_reg;

endmodule