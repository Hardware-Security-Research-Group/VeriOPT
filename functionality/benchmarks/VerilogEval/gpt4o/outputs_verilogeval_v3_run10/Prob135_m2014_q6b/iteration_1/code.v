module TopModule (
    input [2:0] y,    // 3-bit input representing the current state (used internally)
    input w,          // 1-bit input for state transition
    input clk,        // Clock signal for synchronous state updates
    input rstn,       // Active-low reset signal
    output reg Y1     // Output Y1, representing y[1]
);

    // State Definitions using 3-bit encoding
    parameter STATE_A = 3'b000; // State A
    parameter STATE_B = 3'b001; // State B
    parameter STATE_C = 3'b010; // State C
    parameter STATE_D = 3'b011; // State D
    parameter STATE_E = 3'b100; // State E
    parameter STATE_F = 3'b101; // State F

    reg [2:0] current_state;  // Register to hold the current state
    reg [2:0] next_state;     // Register to hold the next state

    // Step 2: State Transition Logic
    always @(*) begin
        case (current_state)
            STATE_A: begin
                if (w == 0)
                    next_state = STATE_B; // Step 3: Transition from A to B on w=0
                else
                    next_state = STATE_A; // Step 3: Remain in A on w=1
            end
            STATE_B: begin
                if (w == 0)
                    next_state = STATE_C; // Step 3: Transition from B to C on w=0
                else
                    next_state = STATE_D; // Step 3: Transition from B to D on w=1
            end
            STATE_C: begin
                if (w == 0)
                    next_state = STATE_E; // Step 3: Transition from C to E on w=0
                else
                    next_state = STATE_D; // Step 3: Transition from C to D on w=1
            end
            STATE_D: begin
                if (w == 0)
                    next_state = STATE_F; // Step 3: Transition from D to F on w=0
                else
                    next_state = STATE_A; // Step 3: Transition from D to A on w=1
            end
            STATE_E: begin
                if (w == 0)
                    next_state = STATE_E; // Step 3: Remain in E on w=0
                else
                    next_state = STATE_D; // Step 3: Transition from E to D on w=1
            end
            STATE_F: begin
                if (w == 0)
                    next_state = STATE_C; // Step 3: Transition from F to C on w=0
                else
                    next_state = STATE_D; // Step 3: Transition from F to D on w=1
            end
            default: next_state = STATE_A; // Default to State A
        endcase
    end

    // Step 4: Update Current State with Clock and Reset Logic
    always @(posedge clk or negedge rstn) begin
        if (!rstn)
            current_state <= STATE_A; // Step 6: Reset logic to set initial state to A
        else
            current_state <= next_state; // Update current state to next state
    end

    // Step 5: Output Logic
    always @(*) begin
        Y1 = current_state[1]; // Output Y1 as y[1]
    end

endmodule