// Step 1: Define the States and State Transitions
// Define 3 states: S0 (initial state), S1 (after seeing '1'), and S2 (after seeing '10')
// Determine the state transitions based on the input signal x
module TopModule(
    input  clk,
    input  aresetn,
    input  x,
    output reg z
);

// Step 2: Define the Output Logic
// Define the output signal z to be asserted (1) when the sequence "101" is detected
reg [1:0] current_state; // current state
reg [1:0] next_state; // next state

// Step 3: Implement the State Machine
// Use a reg type to declare the current state and next state
// Use an always block to implement the state transitions and output logic
always @(posedge clk or negedge aresetn) begin
    // Step 4: Implement the Asynchronous Reset
    // Reset the state machine to the initial state (S0) when the reset signal (aresetn) is low
    if (!aresetn) begin
        current_state <= 2'd0; // reset to S0
        z <= 1'd0; // reset output z
    end else begin
        // Step 1: Define the States and State Transitions
        // Determine the state transitions based on the input signal x
        case (current_state)
            2'd0: begin // S0
                if (x == 1'd1) begin
                    next_state <= 2'd1; // transition to S1
                end else begin
                    next_state <= 2'd0; // stay in S0
                end
            end
            2'd1: begin // S1
                if (x == 1'd0) begin
                    next_state <= 2'd2; // transition to S2
                end else begin
                    next_state <= 2'd1; // stay in S1
                end
            end
            2'd2: begin // S2
                if (x == 1'd1) begin
                    next_state <= 2'd0; // transition to S0 and detect sequence "101"
                    z <= 1'd1; // assert output z
                end else begin
                    next_state <= 2'd2; // stay in S2
                end
            end
        endcase
        current_state <= next_state; // update current state
        if (current_state != 2'd2 || x != 1'd1) begin
            z <= 1'd0; // deassert output z if not in S2 or not detecting sequence "101"
        end
    end
end

endmodule