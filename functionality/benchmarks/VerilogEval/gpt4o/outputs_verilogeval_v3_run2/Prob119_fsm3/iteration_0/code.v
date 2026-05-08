module TopModule (
    input clk,       // Clock signal
    input areset,    // Asynchronous reset signal
    input in,        // Input signal
    output reg out   // Output signal
);

// Step 2: State Encoding
// Define parameters for the states using a 2-bit encoding
parameter A = 2'b00;
parameter B = 2'b01;
parameter C = 2'b10;
parameter D = 2'b11;

// Step 2: Declare state and next_state registers
reg [1:0] state;     // Current state register
reg [1:0] next_state; // Next state register

// Step 3: State Transition Logic
// Implement state transition logic with asynchronous reset
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // Step 4: Asynchronous reset to state A
        state <= A;
    end else begin
        // Update current state to next state
        state <= next_state;
    end
end

// Determine next state based on current state and input
always @(*) begin
    case (state)
        A: begin
            if (in)
                next_state = B; // Transition from A to B on input = 1
            else
                next_state = A; // Stay in A on input = 0
        end
        B: begin
            if (in)
                next_state = B; // Stay in B on input = 1
            else
                next_state = C; // Transition from B to C on input = 0
        end
        C: begin
            if (in)
                next_state = D; // Transition from C to D on input = 1
            else
                next_state = A; // Transition from C to A on input = 0
        end
        D: begin
            if (in)
                next_state = B; // Transition from D to B on input = 1
            else
                next_state = C; // Transition from D to C on input = 0
        end
        default: next_state = A; // Default to state A
    endcase
end

// Step 5: Output Logic
// Implement output logic based on the current state
always @(*) begin
    case (state)
        D: out = 1; // Output is 1 only in state D
        default: out = 0; // Output is 0 in all other states
    endcase
end

endmodule