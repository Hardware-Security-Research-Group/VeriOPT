// Define the TopModule
module TopModule(
    input clk,
    input aresetn,
    input x,
    output reg z
);

// Step 1: Define the states of the finite state machine
parameter S0 = 2'b00; // initial state
parameter S1 = 2'b01; // seen '1' in the sequence
parameter S2 = 2'b10; // seen '10' in the sequence

// Declare the current state and next state
reg [1:0] current_state, next_state;

// Step 2: Implement the state transition logic
always @(posedge clk or negedge aresetn) begin
    // Step 3: Implement the asynchronous reset logic
    if (!aresetn) begin
        // Reset the state machine to the initial state S0
        current_state <= S0;
    end else begin
        // Update the current state
        current_state <= next_state;
    end
end

// Step 4: Implement the next state logic
always @(*) begin
    // Initialize the next state to the current state
    next_state = current_state;
    
    // Step 5: Implement the state transition logic
    case (current_state)
        S0: begin
            // If the input x is '1', transition to state S1
            if (x) begin
                next_state = S1;
            end
        end
        S1: begin
            // If the input x is '0', transition to state S2
            if (!x) begin
                next_state = S2;
            end
        end
        S2: begin
            // If the input x is '1', assert the output signal z to '1' and transition back to state S1
            if (x) begin
                next_state = S1;
                // Step 6: Implement the output logic
                z = 1'b1;
            end else begin
                // Transition back to state S0
                next_state = S0;
                // Step 6: Implement the output logic
                z = 1'b0;
            end
        end
        default: begin
            next_state = S0;
        end
    endcase
end

// Step 6: Implement the output logic
always @(*) begin
    // If we are in state S2 and the input x is '1', assert the output signal z to '1'
    if (current_state == S2 && x) begin
        z = 1'b1;
    end else begin
        z = 1'b0;
    end
end

endmodule