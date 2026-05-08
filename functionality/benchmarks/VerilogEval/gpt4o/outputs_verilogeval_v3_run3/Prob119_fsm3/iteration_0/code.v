module TopModule (
    input clk,
    input areset,
    input in,
    output reg out
);

// Step 1: State Definition
// Define states using parameters
parameter A = 2'b00, B = 2'b01, C = 2'b10, D = 2'b11;

// Step 2: Registers for current and next state
reg [1:0] current_state, next_state;

// Step 2: State Transition Logic
// Always block for updating current_state
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // Asynchronous reset: Set state to A
        current_state <= A;
    end else begin
        // Update current_state to next_state
        current_state <= next_state;
    end
end

// Step 3: Next State Logic
// Combinational logic to determine next_state based on current_state and input
always @(*) begin
    case (current_state)
        A: next_state = (in) ? B : A; // From state A
        B: next_state = (in) ? B : C; // From state B
        C: next_state = (in) ? D : A; // From state C
        D: next_state = (in) ? B : C; // From state D
        default: next_state = A; // Default state
    endcase
end

// Step 4: Output Logic
// Always block to determine output based on current_state
always @(current_state) begin
    case (current_state)
        A: out = 1'b0; // Output for state A
        B: out = 1'b0; // Output for state B
        C: out = 1'b0; // Output for state C
        D: out = 1'b1; // Output for state D
        default: out = 1'b0; // Default output
    endcase
end

endmodule