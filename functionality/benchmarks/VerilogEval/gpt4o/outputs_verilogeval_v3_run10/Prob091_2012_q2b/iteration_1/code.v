module TopModule (
    input [5:0] y,  // State input using one-hot encoding
    input w,        // Input signal for state transition
    output reg Y1,  // Output signal for state flip-flop y[1]
    output reg Y3   // Output signal for state flip-flop y[3]
);

    // Define state constants using one-hot encoding
    parameter STATE_A = 6'b000001;
    parameter STATE_B = 6'b000010;
    parameter STATE_C = 6'b000100;
    parameter STATE_D = 6'b001000;
    parameter STATE_E = 6'b010000;
    parameter STATE_F = 6'b100000;

    // Declare a register to hold the current state
    reg [5:0] current_state;

    // Initialization logic
    initial begin
        current_state = STATE_A; // Fix: Initialize current_state to STATE_A
    end

    // State transition logic
    always @(*) begin
        // Fix: Validate input state
        if (y == STATE_A || y == STATE_B || y == STATE_C || y == STATE_D || y == STATE_E || y == STATE_F) begin
            current_state = y;  // Update current_state with valid input
        end else begin
            current_state = STATE_A;  // Default to STATE_A for invalid input
        end

        case (current_state)
            // State A transitions
            STATE_A: begin
                if (w == 1)
                    current_state = STATE_B;  // Transition to B
                else
                    current_state = STATE_A;  // Remain in A
            end

            // State B transitions
            STATE_B: begin
                if (w == 1)
                    current_state = STATE_C;  // Transition to C
                else
                    current_state = STATE_D;  // Transition to D
            end

            // State C transitions
            STATE_C: begin
                if (w == 1)
                    current_state = STATE_E;  // Transition to E
                else
                    current_state = STATE_D;  // Transition to D
            end

            // State D transitions
            STATE_D: begin
                if (w == 1)
                    current_state = STATE_F;  // Transition to F
                else
                    current_state = STATE_A;  // Transition to A
            end

            // State E transitions
            STATE_E: begin
                if (w == 1)
                    current_state = STATE_E;  // Remain in E
                else
                    current_state = STATE_D;  // Transition to D
            end

            // State F transitions
            STATE_F: begin
                if (w == 1)
                    current_state = STATE_C;  // Transition to C
                else
                    current_state = STATE_D;  // Transition to D
            end

            // Default case to handle any undefined states
            default: begin
                current_state = STATE_A;  // Fix: Reset to A for safety
            end
        endcase
    end

    // Output logic
    always @(*) begin
        // Assign Y1 to the value of current_state[1]
        Y1 = current_state[1];
        // Assign Y3 to the value of current_state[3]
        Y3 = current_state[3];
    end

endmodule