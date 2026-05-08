module TopModule (
    input clk,
    input reset,
    input in,
    output reg disc,
    output reg flag,
    output reg err
);

// Step 1: Define distinct states for the FSM with unique codes
parameter IDLE = 4'b0000;
parameter S1 = 4'b0001;
parameter S2 = 4'b0010;
parameter S3 = 4'b0011;
parameter S4 = 4'b0100;
parameter S5 = 4'b0101;
parameter S6 = 4'b0110;   // Intermediate state for detecting discard
parameter FLAG = 4'b0111; // State for flag detection
parameter ERR = 4'b1000;  // Corrected: Assign a distinct value for ERR

// Step 2: Declare registers for current state, next state, and a counter for consecutive 1s
reg [3:0] state, next_state;
reg [2:0] one_counter;  // Counter to track consecutive 1s

// Step 3: Implement the state transition logic
always @(posedge clk or posedge reset) begin
    if (reset) begin
        state <= IDLE; // Reset to IDLE state
        one_counter <= 3'b000; // Reset counter
    end else begin
        state <= next_state; // Update state
    end
end

// Step 4: Define the state transition and output logic
always @(*) begin
    // Default outputs and next state
    disc = 0;
    flag = 0;
    err = 0;
    next_state = state;  // Default to current state
    one_counter = (state == IDLE || state == FLAG || state == ERR) ? 3'b000 : one_counter;  // Reset counter in specific states

    // State transition logic with output assignment
    case (state)
        IDLE: begin
            if (in) next_state = S1; // Transition to S1 on input 1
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
            if (in) next_state = S6; // Transition to S6 on input 1
            else next_state = IDLE; // Return to IDLE on input 0
        end
        S6: begin
            if (in) begin
                if (one_counter == 3'b110) begin
                    next_state = ERR; // Transition to ERR on 7th input 1
                end else begin
                    one_counter = one_counter + 1; // Increment counter
                    next_state = S6; // Stay in S6
                end
            end else begin
                next_state = FLAG; // Transition to FLAG if 0 follows 011111
                disc = 1; // Assert disc signal if 0111110 detected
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