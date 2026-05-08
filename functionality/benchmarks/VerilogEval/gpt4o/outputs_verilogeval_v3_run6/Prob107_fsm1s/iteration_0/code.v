module TopModule (
    input clk,        // Clock input
    input reset,      // Active-high synchronous reset input
    input in,         // Input signal
    output reg out    // Output signal
);

// Step 2: Define Parameters for States
localparam STATE_A = 1'b0;  // State A with out = 0
localparam STATE_B = 1'b1;  // State B with out = 1

// Step 3: State Register Declaration
reg current_state;  // Register to hold the current state
reg next_state;     // Register to determine the next state

// Step 4: State Transition Logic
always @(posedge clk) begin
    if (reset) begin
        current_state <= STATE_B;  // Reset to state B
    end else begin
        current_state <= next_state;  // Transition to next state
    end
end

// Step 5: Next State Logic
always @(*) begin
    case (current_state)
        STATE_B: begin
            if (in == 0)
                next_state = STATE_A;  // Transition from B to A
            else
                next_state = STATE_B;  // Stay in B
        end
        STATE_A: begin
            if (in == 0)
                next_state = STATE_B;  // Transition from A to B
            else
                next_state = STATE_A;  // Stay in A
        end
        default: next_state = STATE_B;  // Default state
    endcase
end

// Step 6: Output Logic
always @(*) begin
    case (current_state)
        STATE_B: out = 1;  // Output is 1 in state B
        STATE_A: out = 0;  // Output is 0 in state A
        default: out = 1;  // Default output value
    endcase
end

endmodule