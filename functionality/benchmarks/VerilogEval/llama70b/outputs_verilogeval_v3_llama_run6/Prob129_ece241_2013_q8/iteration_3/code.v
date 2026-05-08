// Step 1: Define the Module Interface
module TopModule (
    input  clk,
    input  aresetn,
    input  x,
    output reg z // Fix 1: Change wire to reg for output z
);

// Step 2: Determine the Finite State Machine (FSM) States
parameter S0 = 2'd0; // Initial state, no sequence detected
parameter S1 = 2'd1; // Sequence "10" detected, waiting for the next "1"
parameter S2 = 2'd2; // Sequence "101" detected, output z should be asserted

// Step 3: Define the State Transition Logic
reg [1:0] state; // Current state
reg [1:0] next_state; // Next state

// Step 4: Implement the Asynchronous Reset
always @(negedge aresetn) begin
    // Reset the state machine to State 0
    state <= S0; // Fix 2: Explicitly initialize state during asynchronous reset
    // Fix 3: Initialize z to 0 during asynchronous reset
    z <= 0;
end

// Step 5: Implement the State Transition Logic
always @(posedge clk) begin
    // Step 3: Define the state transition logic based on the input signal x and the current state
    case (state)
        S0: begin
            if (x == 1) begin
                // Transition to State 1 if x is 1
                state <= S1;
            end else begin
                // Stay in State 0 if x is 0
                state <= S0;
            end
        end
        S1: begin
            if (x == 1) begin
                // Transition to State 2 if x is 1
                state <= S2;
            end else begin
                // Transition to State 0 if x is 0
                state <= S0;
            end
        end
        S2: begin
            if (x == 0) begin
                // Transition to State 0 if x is 0
                state <= S0;
            end else if (x == 1) begin
                // Fix 4: Transition back to State 1 if x is 1 in State 2
                state <= S1;
            end
        end
    endcase
end

// Step 6: Implement the Output Logic
always @(posedge clk) begin // Fix 5: Use sequential logic block for output logic
    // Step 5: Implement the output logic for z
    case (state)
        S0: begin
            // Deassert z if in State 0
            z <= 0;
        end
        S1: begin
            // Deassert z if in State 1
            z <= 0;
        end
        S2: begin
            // Assert z if in State 2
            z <= 1;
        end
    endcase
end

endmodule