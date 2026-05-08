// Step 1: Define the Module and Ports
// Define the module name as TopModule with the specified input and output ports
module TopModule(
    input  clk, // clock signal
    input  reset, // reset signal (active-high)
    input  w, // input signal
    output reg z // output signal
);

// Step 2: Define the State Machine
// Define the state machine with the specified states and transitions
// States: A, B, C, D, E, F
// Transitions:
//   A (0) --> B
//   A (0) --> A
//   B (0) --> C
//   B (0) --> D
//   C (0) --> E
//   C (0) --> D
//   D (0) --> F
//   D (0) --> A
//   E (1) --> E
//   E (1) --> D
//   F (1) --> C
//   F (1) --> D
reg [2:0] state; // current state
reg [2:0] next_state; // next state

// Step 3: Assign State Codes
// Assign state codes to each state
// State A: 3'b000
// State B: 3'b001
// State C: 3'b010
// State D: 3'b011
// State E: 3'b100
// State F: 3'b101
parameter A = 3'b000;
parameter B = 3'b001;
parameter C = 3'b010;
parameter D = 3'b011;
parameter E = 3'b100;
parameter F = 3'b101;

// Step 4: Implement the State Table
// Implement the state table using a separate always block
// Use a case statement to handle each state and transition
// Use the input signal w to determine the next state
always @(*) begin
    // Step 4: Implement the state table
    case (state)
        A: // State A
            if (w == 1'b0) begin
                next_state = B; // Transition to State B
            end else begin
                next_state = A; // Stay in State A
            end
        B: // State B
            if (w == 1'b0) begin
                next_state = C; // Transition to State C
            end else begin
                next_state = D; // Transition to State D
            end
        C: // State C
            if (w == 1'b0) begin
                next_state = E; // Transition to State E
            end else begin
                next_state = D; // Transition to State D
            end
        D: // State D
            if (w == 1'b0) begin
                next_state = F; // Transition to State F
            end else begin
                next_state = A; // Transition to State A
            end
        E: // State E
            if (w == 1'b1) begin
                next_state = E; // Stay in State E
            end else begin
                next_state = D; // Transition to State D
            end
        F: // State F
            if (w == 1'b1) begin
                next_state = C; // Transition to State C
            end else begin
                next_state = D; // Transition to State D
            end
        default: next_state = A; // Default to State A
    endcase
end

// Step 5: Implement the State Flip-Flops
// Implement the state flip-flops using a separate always block
// Use a register to store the current state
// Update the current state on the positive edge of the clock
always @(posedge clk or posedge reset) begin
    // Step 5: Implement the state flip-flops
    if (reset) begin
        state <= A; // Reset to State A
    end else begin
        state <= next_state; // Update the current state
    end
end

// Step 6: Implement the Output Logic
// Implement the output logic using either a continuous assignment statement or an always block
// Use the current state to determine the output signal z
// For simplicity, let's assume the output signal z is 1 when the state is E or F
// FIX: Update the output signal z on the positive edge of the clock
always @(posedge clk) begin
    // Step 6: Implement the output logic
    // FIX: Use non-blocking assignment to update the output signal z
    case (state)
        E, F: z <= 1'b1; // Output 1 when in State E or F
        default: z <= 1'b0; // Output 0 otherwise
    endcase
end

// Step 7: Handle Reset
// Handle the reset signal
// Reset the state machine to State A when the reset signal is high
// Already handled in Step 5

endmodule