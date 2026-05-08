module JC_counter (
    input clk,
    input rst_n,
    output reg [63:0] Q
);

// Step 2: Define internal registers and wires
// Removed the re-declaration of Q as a reg, since it is already declared as an output port
// reg [63:0] Q; // Removed this line to fix the error
// Fix: Removed the re-declaration to avoid conflict with the output port Q

// Step 3: Implement the reset logic
// Step 5: Implement clock and reset sensitivity
always @(posedge clk or negedge rst_n) begin
    // Step 3: Reset logic
    if (!rst_n) begin
        // Reset the counter value Q to 0
        Q <= 64'd0;
    end
    // Step 4: Implement the counter increment and decrement logic
    else begin
        // If Q[0] is 0, increment the counter by shifting the current value Q[63:1] to the right and appending a 1 at the most significant bit position
        if (Q[0] == 1'b0) begin
            // Increment counter
            Q <= {1'b1, Q[63:1]};
        end
        // If Q[0] is 1, decrement the counter by shifting the current value Q[63:1] to the right and appending a 0 at the most significant bit position
        else begin
            // Decrement counter
            Q <= {1'b0, Q[63:1]};
        end
    end
end

endmodule