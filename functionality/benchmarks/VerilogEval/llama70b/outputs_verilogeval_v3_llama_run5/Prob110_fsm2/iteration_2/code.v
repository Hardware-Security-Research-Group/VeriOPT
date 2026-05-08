// Define the TopModule with input and output ports
module TopModule(
    input  clk,
    input  areset,
    input  j,
    input  k,
    output reg out
);

// Define the states of the Moore state machine
parameter OFF = 1'b0;
parameter ON  = 1'b1;

// Define the current state register
reg current_state;

// Implement the state machine with asynchronous reset
always @(posedge clk or negedge areset) begin
    // Fix: Changed to asynchronous reset by checking !areset
    if (!areset) begin
        // Initialize the current state to OFF on reset
        current_state <= OFF;
    end else begin
        // Implement the state transition logic
        case (current_state)
            OFF: begin
                // Transition to ON if j is 1
                if (j) begin
                    current_state <= ON;
                end else begin
                    // Stay in OFF if j is 0
                    current_state <= OFF;
                end
            end
            ON: begin
                // Transition to OFF if k is 1
                if (k) begin
                    current_state <= OFF;
                end else begin
                    // Stay in ON if k is 0
                    current_state <= ON;
                end
            end
        endcase
    end
end

// Implement the output logic
// Fix: Added separate always block for output logic
always @(posedge clk or negedge areset) begin
    // Fix: Reset the output to 0 on reset
    if (!areset) begin
        out <= 1'b0;
    end else begin
        // Implement the output logic based on the current state
        case (current_state)
            OFF: begin
                // Output is 0 when in state OFF
                out <= 1'b0;
            end
            ON: begin
                // Output is 1 when in state ON
                out <= 1'b1;
            end
        endcase
    end
end

endmodule