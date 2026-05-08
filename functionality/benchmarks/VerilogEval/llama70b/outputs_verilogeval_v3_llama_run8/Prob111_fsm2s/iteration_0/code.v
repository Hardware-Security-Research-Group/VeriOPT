module TopModule(
    input clk,
    input reset,
    input j,
    input k,
    output reg out
);

// Parameter and Variable Declaration
// Step 1: Declare the states of the Moore state machine as parameters
parameter OFF = 1'b0;
parameter ON = 1'b1;

// Step 2: Declare a register to store the current state of the state machine
reg current_state;

// Implementation Steps
// Step 3: State Machine Logic
// Implement the state machine logic using a case statement or if-else statements
// to determine the next state based on the current state and input values (j and k)
always @(posedge clk) begin
    // Step 4: Handle the reset condition to reset the state machine to the OFF state when reset is high
    if (reset) begin
        current_state <= OFF;
    end else begin
        // Step 5: Determine the next state based on the current state and input values (j and k)
        case (current_state)
            OFF: begin
                // Step 6: Transition to ON state when j is 1
                if (j) begin
                    current_state <= ON;
                end else begin
                    current_state <= OFF;
                end
            end
            ON: begin
                // Step 7: Transition to OFF state when k is 1
                if (k) begin
                    current_state <= OFF;
                end else begin
                    current_state <= ON;
                end
            end
        endcase
    end
end

// Step 8: Output Logic
// Implement the output logic to determine the value of out based on the current state of the state machine
always @(current_state) begin
    // Step 9: Determine the output value based on the current state
    case (current_state)
        OFF: out <= 1'b0;
        ON: out <= 1'b1;
    endcase
end

// Step 10: Initialize the current state to OFF
initial begin
    current_state <= OFF;
end

endmodule