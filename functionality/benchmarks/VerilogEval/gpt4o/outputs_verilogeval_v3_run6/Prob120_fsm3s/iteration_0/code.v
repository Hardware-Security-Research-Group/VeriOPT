module TopModule (
    input clk,
    input reset,
    input in,
    output reg out
);

// Step 2: State Definitions
// Define state parameters for A, B, C, D
parameter A = 2'b00, B = 2'b01, C = 2'b10, D = 2'b11;

// Define a 2-bit register to hold the current state
reg [1:0] state;

// Define a 2-bit register to hold the next state
reg [1:0] next_state;

// Step 3: State Transition Logic
// Always block triggered on the positive edge of the clock
always @(posedge clk) begin
    // Check if reset is active high
    if (reset) 
        // If reset, set state to A
        state <= A;
    else 
        // Otherwise, update the state to next_state
        state <= next_state;
end

// Determine next_state based on current state and input
always @(*) begin
    case (state)
        A: begin
            if (in)
                next_state = B; // Transition to B if input is 1
            else
                next_state = A; // Stay in A if input is 0
        end
        B: begin
            if (in)
                next_state = B; // Stay in B if input is 1
            else
                next_state = C; // Transition to C if input is 0
        end
        C: begin
            if (in)
                next_state = D; // Transition to D if input is 1
            else
                next_state = A; // Transition to A if input is 0
        end
        D: begin
            if (in)
                next_state = B; // Transition to B if input is 1
            else
                next_state = C; // Transition to C if input is 0
        end
        default: next_state = A; // Default case to handle unexpected conditions
    endcase
end

// Step 4: Output Logic
// Determine output based on current state
always @(*) begin
    case (state)
        A, B, C: out = 0; // Output is 0 in states A, B, and C
        D: out = 1;       // Output is 1 in state D
        default: out = 0; // Default output to handle unexpected conditions
    endcase
end

endmodule