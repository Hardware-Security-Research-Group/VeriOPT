module TopModule (
    input clk,
    input reset,
    input w,
    output reg z
);

// Define state parameters for A, B, C, D, E, F
parameter A = 3'b000; // State A
parameter B = 3'b001; // State B
parameter C = 3'b010; // State C
parameter D = 3'b011; // State D
parameter E = 3'b100; // State E
parameter F = 3'b101; // State F

// Declare registers for current state and next state
reg [2:0] current_state, next_state;

// State transition logic on clock edge and reset
always @(posedge clk or posedge reset) begin
    if (reset) begin
        current_state <= A; // Fix: Ensure reset initializes to state A
    end else begin
        current_state <= next_state; // Update current state to next state
    end
end

// Determine next state based on current state and input `w`
always @(*) begin
    case (current_state)
        A: begin
            if (w) next_state = A; // Stay in A if w is 1
            else next_state = B; // Transition to B if w is 0
        end
        B: begin
            if (w) next_state = D; // Transition to D if w is 1
            else next_state = C; // Transition to C if w is 0
        end
        C: begin
            if (w) next_state = D; // Transition to D if w is 1
            else next_state = E; // Transition to E if w is 0
        end
        D: begin
            if (w) next_state = A; // Transition to A if w is 1
            else next_state = F; // Transition to F if w is 0
        end
        E: begin
            if (w) next_state = D; // Transition to D if w is 1
            else next_state = E; // Stay in E if w is 0
        end
        F: begin
            if (w) next_state = D; // Transition to D if w is 1
            else next_state = C; // Transition to C if w is 0
        end
        default: next_state = A; // Default case for safety
    endcase
end

// Output logic: set `z` based on the next state
always @(posedge clk or posedge reset) begin
    if (reset) begin
        z <= 0; // Fix: Ensure z is reset
    end else begin
        case (next_state)
            E, F: z <= 1; // Fix: Ensure z is set in the next state
            default: z <= 0; // Set z to 0 in other states
        endcase
    end
end

endmodule