module TopModule (
    input clk,
    input areset,
    input in,
    output reg out
);

    // Step 2: Define the state parameters for the FSM
    parameter STATE_A = 2'b00;
    parameter STATE_B = 2'b01;
    parameter STATE_C = 2'b10;
    parameter STATE_D = 2'b11;

    // Step 3: Declare the registers for storing the current and next states
    reg [1:0] current_state, next_state;

    // Step 4: Create an always block to handle state transitions
    always @(posedge clk or posedge areset) begin
        if (areset) begin
            // If areset is active, set current_state to STATE_A
            current_state <= STATE_A;
        end else begin
            // Otherwise, update current_state to next_state
            current_state <= next_state;
        end
    end

    // Step 5: Implement the always block for state transition logic
    always @(*) begin
        case (current_state)
            STATE_A: begin
                // Transition logic for STATE_A
                if (in == 0)
                    next_state = STATE_A;
                else
                    next_state = STATE_B;
            end
            STATE_B: begin
                // Transition logic for STATE_B
                if (in == 0)
                    next_state = STATE_C;
                else
                    next_state = STATE_B;
            end
            STATE_C: begin
                // Transition logic for STATE_C
                if (in == 0)
                    next_state = STATE_A;
                else
                    next_state = STATE_D;
            end
            STATE_D: begin
                // Transition logic for STATE_D
                if (in == 0)
                    next_state = STATE_C;
                else
                    next_state = STATE_B;
            end
            default: begin
                next_state = STATE_A;
            end
        endcase
    end

    // Step 6: Implement the always block for output logic
    always @(*) begin
        case (current_state)
            STATE_A, STATE_B, STATE_C: out = 0; // Output is 0 for states A, B, and C
            STATE_D: out = 1;                  // Output is 1 for state D
            default: out = 0;
        endcase
    end

endmodule