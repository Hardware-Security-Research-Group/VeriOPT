module TopModule(
    input clk,
    input reset,
    input w,
    output reg z
);

    // Step 2: Declare parameters for state encoding
    parameter STATE_A = 3'b000;
    parameter STATE_B = 3'b001;
    parameter STATE_C = 3'b010;
    parameter STATE_D = 3'b011;
    parameter STATE_E = 3'b100;
    parameter STATE_F = 3'b101;

    // Step 3: Declare registers for current state and next state
    reg [2:0] current_state, next_state;

    // Step 4: Implement state transition logic
    always @(*) begin
        case (current_state)
            STATE_A: begin
                // 4a: Handle state A transitions
                if (w)
                    next_state = STATE_B; // 4b: Transition to STATE_B
                else
                    next_state = STATE_A; // 4b: Remain in STATE_A
            end
            STATE_B: begin
                // 4a: Handle state B transitions
                if (w)
                    next_state = STATE_C; // 4b: Transition to STATE_C
                else
                    next_state = STATE_D; // 4b: Transition to STATE_D
            end
            STATE_C: begin
                // 4a: Handle state C transitions
                if (w)
                    next_state = STATE_E; // 4b: Transition to STATE_E
                else
                    next_state = STATE_D; // 4b: Transition to STATE_D
            end
            STATE_D: begin
                // 4a: Handle state D transitions
                if (w)
                    next_state = STATE_F; // 4b: Transition to STATE_F
                else
                    next_state = STATE_A; // 4b: Transition to STATE_A
            end
            STATE_E: begin
                // 4a: Handle state E transitions
                if (w)
                    next_state = STATE_E; // 4b: Remain in STATE_E
                else
                    next_state = STATE_D; // 4b: Transition to STATE_D
            end
            STATE_F: begin
                // 4a: Handle state F transitions
                if (w)
                    next_state = STATE_C; // 4b: Transition to STATE_C
                else
                    next_state = STATE_D; // 4b: Transition to STATE_D
            end
            default: next_state = STATE_A; // Default case
        endcase
    end

    // Step 5: Implement state register logic with synchronous reset
    always @(posedge clk) begin
        if (reset)
            current_state <= STATE_A; // Fix: Reset to STATE_A synchronously
        else
            current_state <= next_state; // Update current state
    end

    // Step 6: Implement output logic for z
    always @(*) begin
        case (current_state)
            STATE_E, STATE_F: z = 1; // z is 1 in STATE_E and STATE_F
            default: z = 0; // z is 0 in all other states
        endcase
    end

endmodule