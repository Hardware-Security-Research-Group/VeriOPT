module TopModule (
    input clk,
    input reset,
    input in,
    output reg disc,
    output reg flag,
    output reg err
);

// State definitions for the FSM
parameter IDLE = 3'd0;
parameter ONE = 3'd1;
parameter TWO_ONES = 3'd2;
parameter THREE_ONES = 3'd3;
parameter FOUR_ONES = 3'd4;
parameter FIVE_ONES = 3'd5;
parameter SIX_ONES = 3'd6;
parameter SEVEN_ONES = 3'd7;

// State register
reg [2:0] state, next_state;

// Step 3: State Transition Logic
always @(posedge clk) begin
    if (reset) begin
        // Reset state to IDLE on synchronous reset
        state <= IDLE;
    end else begin
        // Update state to next state on each clock edge
        state <= next_state;
    end
end

// Step 4: Next State Logic
always @(*) begin
    // Default next state is the current state
    next_state = state;
    // Default output values
    disc = 1'b0;
    flag = 1'b0;
    err = 1'b0;
    
    case (state)
        IDLE: begin
            if (in) next_state = ONE; // Transition to ONE on detecting first '1'
        end
        ONE: begin
            if (in) next_state = TWO_ONES; // Transition to TWO_ONES on detecting second '1'
            else next_state = IDLE; // Back to IDLE if a '0' is detected
        end
        TWO_ONES: begin
            if (in) next_state = THREE_ONES; // Transition to THREE_ONES on detecting third '1'
            else next_state = IDLE; // Back to IDLE if a '0' is detected
        end
        THREE_ONES: begin
            if (in) next_state = FOUR_ONES; // Transition to FOUR_ONES on detecting fourth '1'
            else next_state = IDLE; // Back to IDLE if a '0' is detected
        end
        FOUR_ONES: begin
            if (in) next_state = FIVE_ONES; // Transition to FIVE_ONES on detecting fifth '1'
            else next_state = IDLE; // Back to IDLE if a '0' is detected
        end
        FIVE_ONES: begin
            if (in) next_state = SIX_ONES; // Transition to SIX_ONES on detecting sixth '1'
            else next_state = IDLE; // Back to IDLE if a '0' is detected
        end
        SIX_ONES: begin
            if (in) begin
                next_state = SEVEN_ONES; // Transition to SEVEN_ONES on detecting seventh '1'
            end else begin
                next_state = IDLE; // Back to IDLE if a '0' is detected
                disc = 1'b1; // Fix: Assert disc for pattern 0111110
            end
        end
        SEVEN_ONES: begin
            if (!in) next_state = IDLE; // Back to IDLE if a '0' is detected
            err = 1'b1; // Assert err for 7 or more consecutive '1's
        end
    endcase

    // Fix: Ensure flag is correctly asserted for pattern 01111110
    if (state == SIX_ONES && next_state == IDLE && !in) begin
        flag = 1'b1; // Assert flag for pattern 01111110
    end
end

endmodule