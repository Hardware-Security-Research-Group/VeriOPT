// Step 1: Define the parameters and states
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

// Step 2: Determine the state transition logic
// Implement the state transition logic based on the given diagram
reg current_state;
reg next_state;

// Step 3: Implement the state machine
// Use a case statement to implement the state transition logic
always @(posedge clk or posedge areset) begin
    // Step 5: Implement the reset logic
    // Reset the state machine to state OFF when areset is high
    if (areset) begin
        current_state <= OFF;
    end else begin
        // Step 2: Determine the state transition logic
        case (current_state)
            OFF: begin
                if (j) begin
                    next_state <= ON;
                end else begin
                    next_state <= OFF;
                end
            end
            ON: begin
                if (k) begin
                    next_state <= OFF;
                end else begin
                    next_state <= ON;
                end
            end
        endcase
        current_state <= next_state;
    end
end

// Step 4: Implement the output logic
// Implement the output logic based on the current state
always @(*) begin
    case (current_state)
        OFF: out <= 1'b0;
        ON:  out <= 1'b1;
    endcase
end

endmodule