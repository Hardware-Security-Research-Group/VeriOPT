module TopModule (
    input clk,
    input reset,
    input w,
    output reg z
);

// Step 1: Define State Parameters
parameter STATE_A = 3'b000;
parameter STATE_B = 3'b001;
parameter STATE_C = 3'b010;
parameter STATE_D = 3'b011;
parameter STATE_E = 3'b100;
parameter STATE_F = 3'b101;

// Step 3: State Declaration
reg [2:0] current_state, next_state;

// Step 4: Synchronous State Transition (State Flip-Flops)
always @(posedge clk) begin
    if (reset) begin
        // If reset is active, set the current state to STATE_A
        current_state <= STATE_A;
    end else begin
        // Otherwise, update the current state to the next state
        current_state <= next_state;
    end
end

// Step 5: State Transition Logic (State Table)
always @(*) begin
    case (current_state)
        STATE_A: begin
            if (w) begin
                next_state = STATE_B; // Transition to STATE_B if w is 1
            end else begin
                next_state = STATE_A; // Stay in STATE_A if w is 0
            end
        end
        STATE_B: begin
            if (w) begin
                next_state = STATE_C; // Transition to STATE_C if w is 1
            end else begin
                next_state = STATE_D; // Transition to STATE_D if w is 0
            end
        end
        STATE_C: begin
            if (w) begin
                next_state = STATE_E; // Transition to STATE_E if w is 1
            end else begin
                next_state = STATE_D; // Transition to STATE_D if w is 0
            end
        end
        STATE_D: begin
            if (w) begin
                next_state = STATE_F; // Transition to STATE_F if w is 1
            end else begin
                next_state = STATE_A; // Transition to STATE_A if w is 0
            end
        end
        STATE_E: begin
            if (w) begin
                next_state = STATE_E; // Stay in STATE_E if w is 1
            end else begin
                next_state = STATE_D; // Transition to STATE_D if w is 0
            end
        end
        STATE_F: begin
            if (w) begin
                next_state = STATE_C; // Transition to STATE_C if w is 1
            end else begin
                next_state = STATE_D; // Transition to STATE_D if w is 0
            end
        end
        default: next_state = STATE_A; // Default state
    endcase
end

// Step 6: Output Logic
always @(*) begin
    case (current_state)
        STATE_E, STATE_F: z = 1; // Set z to 1 if current state is STATE_E or STATE_F
        default: z = 0; // Set z to 0 for all other states
    endcase
end

endmodule