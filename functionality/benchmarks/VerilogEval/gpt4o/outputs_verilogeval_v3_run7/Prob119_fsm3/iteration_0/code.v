// Top-level module declaration for the Moore state machine
module TopModule (
    input clk,          // Clock input
    input areset,       // Asynchronous reset input
    input in,           // Input signal
    output reg out      // Output signal
);

// State encoding using parameters
parameter STATE_A = 2'b00; // State A
parameter STATE_B = 2'b01; // State B
parameter STATE_C = 2'b10; // State C
parameter STATE_D = 2'b11; // State D

// Registers for current and next state
reg [1:0] state;      // Current state register
reg [1:0] next_state; // Next state register

// Step 2: State Register
// Sequential logic block to update the current state
always @(posedge clk or posedge areset) begin
    if (areset)
        state <= STATE_A;  // Asynchronous reset to state A
    else
        state <= next_state; // Update current state with next state
end

// Step 3: State Transition Logic
// Combinational logic block to determine next state
always @(*) begin
    case (state)
        STATE_A: begin
            if (in)
                next_state = STATE_B; // Transition from A to B on input 1
            else
                next_state = STATE_A; // Remain in A on input 0
        end
        STATE_B: begin
            if (in)
                next_state = STATE_B; // Remain in B on input 1
            else
                next_state = STATE_C; // Transition from B to C on input 0
        end
        STATE_C: begin
            if (in)
                next_state = STATE_D; // Transition from C to D on input 1
            else
                next_state = STATE_A; // Transition from C to A on input 0
        end
        STATE_D: begin
            if (in)
                next_state = STATE_B; // Transition from D to B on input 1
            else
                next_state = STATE_C; // Transition from D to C on input 0
        end
        default: next_state = STATE_A; // Default state is A
    endcase
end

// Step 4: Output Logic
// Combinational logic block to determine output based on current state
always @(*) begin
    case (state)
        STATE_A, STATE_B, STATE_C: out = 0; // Output 0 for states A, B, C
        STATE_D: out = 1; // Output 1 for state D
        default: out = 0; // Default output is 0
    endcase
end

endmodule