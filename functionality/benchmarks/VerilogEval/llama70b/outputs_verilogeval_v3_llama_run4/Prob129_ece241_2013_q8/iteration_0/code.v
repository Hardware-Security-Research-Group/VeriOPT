module TopModule(
    input  clk,
    input  aresetn,
    input  x,
    output reg z
);

// Step 1: Declare the module TopModule with the specified input and output ports
// (already done above)

// Step 2: Define the states of the finite state machine (FSM)
parameter S0 = 2'd0; // Initial state
parameter S1 = 2'd1; // State after detecting the first '1' in the sequence
parameter S2 = 2'd2; // State after detecting the '0' in the sequence

// Step 3: Implement the state transition logic using a case statement
reg [1:0] current_state; // Register to store the current state
reg [1:0] next_state; // Register to store the next state

always @(posedge clk or negedge aresetn) begin
    // Step 5: Implement the asynchronous reset logic
    if (!aresetn) begin
        current_state <= S0; // Reset to the initial state S0
    end else begin
        current_state <= next_state; // Update the current state
    end
end

always @(*) begin
    // Step 4: Implement the output logic for the z signal
    case (current_state)
        S0: begin
            if (x) begin
                next_state = S1; // Transition to state S1 if x is '1'
            end else begin
                next_state = S0; // Stay in state S0 if x is '0'
            end
            z = 1'b0; // Deassert the z signal
        end
        S1: begin
            if (!x) begin
                next_state = S2; // Transition to state S2 if x is '0'
            end else begin
                next_state = S1; // Stay in state S1 if x is '1'
            end
            z = 1'b0; // Deassert the z signal
        end
        S2: begin
            if (x) begin
                next_state = S1; // Transition to state S1 if x is '1'
                z = 1'b1; // Assert the z signal
            end else begin
                next_state = S0; // Transition to state S0 if x is '0'
                z = 1'b0; // Deassert the z signal
            end
        end
    endcase
end

// Step 6: Use a always block to update the state and output signals on the positive edge of the clock signal clk
// (already done above)

endmodule