module TopModule (
    input clk,         // Clock signal
    input reset,       // Synchronous active-high reset
    input w,           // Input signal
    output reg z       // Output signal
);

// Fix: Define state parameters with clear encoding
parameter A = 3'b000;
parameter B = 3'b001;
parameter C = 3'b010;
parameter D = 3'b011;
parameter E = 3'b100;
parameter F = 3'b101;

// Fix: Declare registers for current and next state
reg [2:0] state, next_state;

// Debug: Add registers to track state transitions and output for debugging
reg [2:0] debug_state;
reg debug_z;

// Fix: State Transition Logic
// This always block determines the current state based on clk and reset
always @(posedge clk or posedge reset) begin
    if (reset)
        state <= A; // Reset to state A
    else
        state <= next_state; // Update state to next_state
    
    // Debug: Track the state for observation
    debug_state <= state;
    debug_z <= z; // Track the output for observation
end

// Fix: Enhanced Next State Logic
// This always block determines the next state based on the current state and input w
always @(*) begin
    case (state)
        A: begin
            if (w)
                next_state = B; // Transition from A to B on w = 1
            else
                next_state = A; // Remain in A on w = 0
        end
        B: begin
            if (w)
                next_state = C; // Transition from B to C on w = 1
            else
                next_state = D; // Transition from B to D on w = 0
        end
        C: begin
            if (w)
                next_state = E; // Transition from C to E on w = 1
            else
                next_state = D; // Transition from C to D on w = 0
        end
        D: begin
            if (w)
                next_state = F; // Transition from D to F on w = 1
            else
                next_state = A; // Transition from D to A on w = 0
        end
        E: begin
            if (w)
                next_state = E; // Remain in E on w = 1
            else
                next_state = D; // Transition from E to D on w = 0
        end
        F: begin
            if (w)
                next_state = C; // Transition from F to C on w = 1
            else
                next_state = D; // Transition from F to D on w = 0
        end
        default: next_state = A; // Default to state A
    endcase
end

// Fix: Stable Output Logic
// This always block determines the output z based on the current state
always @(*) begin
    case (state)
        E: z = 1; // Output z = 1 in state E
        F: z = 1; // Output z = 1 in state F
        default: z = 0; // Output z = 0 in all other states
    endcase
end

endmodule