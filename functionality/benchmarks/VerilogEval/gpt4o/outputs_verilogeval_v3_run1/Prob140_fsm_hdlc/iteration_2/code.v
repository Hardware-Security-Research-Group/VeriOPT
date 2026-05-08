module TopModule (
    input clk,
    input reset,
    input in,
    output reg disc,
    output reg flag,
    output reg err
);

// Step 1: Define distinct states for the FSM
parameter IDLE = 3'b000;
parameter S1 = 3'b001;
parameter S2 = 3'b010;
parameter S3 = 3'b011;
parameter S4 = 3'b100;
parameter S5 = 3'b101;
parameter S6 = 3'b110;   // Intermediate state for detecting discard
parameter FLAG = 3'b111; // State for flag detection
parameter ERR = 3'b000;  // Corrected: Assign a distinct value for ERR

// Step 2: Declare registers for current state and next state
reg [2:0] state, next_state;

// Step 3: Implement the state transition logic
always @(posedge clk) begin
    if (reset) begin
        state <= IDLE; // Reset to IDLE state
    end else begin
        state <= next_state; // Update state
    end
end

// Step 4: Define the state transition and output logic
always @(*) begin
    // Default outputs
    disc = 0;
    flag = 0;
    err = 0;

    // State transition logic with output assignment
    case (state)
        IDLE: begin
            if (in) next_state = S1; // Transition to S1 on input 1
            else next_state = IDLE; // Remain in IDLE on input 0
        end
        S1: begin
            if (in) next_state = S2; // Transition to S2 on input 1
            else next_state = IDLE; // Return to IDLE on input 0
        end
        S2: begin
            if (in) next_state = S3; // Transition to S3 on input 1
            else next_state = IDLE; // Return to IDLE on input 0
        end
        S3: begin
            if (in) next_state = S4; // Transition to S4 on input 1
            else next_state = IDLE; // Return to IDLE on input 0
        end
        S4: begin
            if (in) next_state = S5; // Transition to S5 on input 1
            else next_state = IDLE; // Return to IDLE on input 0
        end
        S5: begin
            if (in) next_state = ERR; // Transition to ERR on 7th input 1
            else next_state = S6; // Transition to S6 on input 0 for DISC
        end
        S6: begin
            if (in) next_state = FLAG; // Transition to FLAG if another 1 follows
            else begin
                disc = 1; // Assert disc signal
                next_state = IDLE; // Return to IDLE
            end
        end
        FLAG: begin
            flag = 1; // Assert flag signal
            next_state = IDLE; // Return to IDLE
        end
        ERR: begin
            err = 1; // Assert err signal
            next_state = IDLE; // Return to IDLE
        end
    endcase
end

endmodule