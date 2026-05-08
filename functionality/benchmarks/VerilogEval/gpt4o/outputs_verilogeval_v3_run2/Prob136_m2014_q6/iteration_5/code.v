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

// State transition logic with synchronous reset
always @(posedge clk or posedge reset) begin
    if (reset) begin
        current_state <= A; // Synchronous reset to state A
        z <= 0; // Reset z to 0
    end else begin
        current_state <= next_state; // Update current state to next state
    end
end

// Determine next state based on current state and input `w`
always @(*) begin
    case (current_state)
        A: next_state = (w) ? A : B; // Use ternary operator for clarity
        B: next_state = (w) ? D : C;
        C: next_state = (w) ? D : E;
        D: next_state = (w) ? A : F;
        E: next_state = (w) ? D : E;
        F: next_state = (w) ? D : C;
        default: next_state = A; // Default case for safety
    endcase
end

// Output logic: set `z` based on the current state
always @(posedge clk) begin
    case (current_state)
        E, F: z <= 1; // Set z to 1 in states E and F
        default: z <= 0; // Set z to 0 in other states
    endcase
end

endmodule