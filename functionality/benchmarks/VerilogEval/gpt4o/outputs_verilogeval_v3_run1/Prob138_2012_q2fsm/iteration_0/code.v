module TopModule (
    input clk,
    input reset,
    input w,
    output reg z
);

// Define state parameters for the FSM
parameter STATE_A = 3'b000;
parameter STATE_B = 3'b001;
parameter STATE_C = 3'b010;
parameter STATE_D = 3'b011;
parameter STATE_E = 3'b100;
parameter STATE_F = 3'b101;

// Register to hold the current state
reg [2:0] state;

// Wire to hold the next state
reg [2:0] next_state;

// Step 1: State Flip-Flops
// Synchronous reset and state update logic
always @(posedge clk) begin
    if (reset) begin
        // If reset is asserted, go to STATE_A
        state <= STATE_A;
    end else begin
        // Otherwise, update the state to the next state
        state <= next_state;
    end
end

// Step 2: State Table (Next State Logic)
// Logic to determine the next state based on the current state and input w
always @(*) begin
    case (state)
        STATE_A: begin
            // If current state is A
            if (w)
                next_state = STATE_B; // Transition to STATE_B on w = 1
            else
                next_state = STATE_A; // Remain in STATE_A on w = 0
        end
        STATE_B: begin
            // If current state is B
            if (w)
                next_state = STATE_C; // Transition to STATE_C on w = 1
            else
                next_state = STATE_D; // Transition to STATE_D on w = 0
        end
        STATE_C: begin
            // If current state is C
            if (w)
                next_state = STATE_E; // Transition to STATE_E on w = 1
            else
                next_state = STATE_D; // Transition to STATE_D on w = 0
        end
        STATE_D: begin
            // If current state is D
            if (w)
                next_state = STATE_F; // Transition to STATE_F on w = 1
            else
                next_state = STATE_A; // Transition to STATE_A on w = 0
        end
        STATE_E: begin
            // If current state is E
            if (w)
                next_state = STATE_E; // Remain in STATE_E on w = 1
            else
                next_state = STATE_D; // Transition to STATE_D on w = 0
        end
        STATE_F: begin
            // If current state is F
            if (w)
                next_state = STATE_C; // Transition to STATE_C on w = 1
            else
                next_state = STATE_D; // Transition to STATE_D on w = 0
        end
        default: begin
            next_state = STATE_A; // Default to STATE_A
        end
    endcase
end

// Step 3: Output Logic
// Logic to determine the output z based on the current state
always @(*) begin
    case (state)
        STATE_E, STATE_F: z = 1'b1; // Output 1 in states E and F
        default: z = 1'b0; // Output 0 in all other states
    endcase
end

endmodule