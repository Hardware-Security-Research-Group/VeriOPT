module TopModule(
    input clk,
    input areset,
    input j,
    input k,
    output out
);

// Step 1: Define the module interface
// The module name is TopModule, and the input ports are clk, areset, j, and k
// The output port is out

// Step 2: Define the state machine states and transitions
// Define two states: OFF and ON
parameter OFF = 1'b0;
parameter ON = 1'b1;

// Step 3: Define the output logic
// Define the output signal out based on the current state
reg current_state;
reg next_state;

// Step 4: Implement the state machine using a finite state machine (FSM)
// Use a reg or wire to represent the current state
// Use a case statement or if-else statement to implement the state transitions
always @(*) begin
    // Step 4: Implement the state machine using a finite state machine (FSM)
    case (current_state)
        OFF: begin
            // If j is 0, stay in OFF state
            // If j is 1, transition to ON state
            if (j == 1'b1) begin
                next_state = ON;
            end else begin
                next_state = OFF;
            end
        end
        ON: begin
            // If k is 0, stay in ON state
            // If k is 1, transition to OFF state
            if (k == 1'b1) begin
                next_state = OFF;
            end else begin
                next_state = ON;
            end
        end
        default: next_state = OFF;
    endcase
end

// Step 5: Handle the asynchronous reset
// Use an if statement to check for the asynchronous reset condition (areset is high)
// If the reset condition is true, set the current state to OFF and reset the output signal out to 0
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // Asynchronous reset: set current state to OFF
        current_state <= OFF;
    end else begin
        // Update current state with next state
        current_state <= next_state;
    end
end

// Step 6: Assign the output signal
// Assign the output signal out based on the current state
assign out = (current_state == ON) ? 1'b1 : 1'b0;

endmodule