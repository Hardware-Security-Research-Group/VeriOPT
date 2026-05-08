module TopModule(
    input clk,    // Clock input
    input reset,  // Reset input, active high
    input in,     // Input signal for state transitions
    output reg out // Output signal
);

    // Step 2: Define State Parameters
    parameter A = 2'b00, // State A
              B = 2'b01, // State B
              C = 2'b10, // State C
              D = 2'b11; // State D

    // Step 3: Declare State Registers
    reg [1:0] current_state; // Register to hold the current state
    reg [1:0] next_state;    // Register to hold the next state

    // Step 4: State Transition Logic
    always @(posedge clk) begin
        if (reset) begin
            // If reset is high, set current state to A
            current_state <= A;
        end else begin
            // Otherwise, update current state to next state
            current_state <= next_state;
        end
    end

    // Step 5: Next State Logic
    always @(*) begin
        case (current_state)
            A: begin
                // State A transitions
                if (in == 1'b0)
                    next_state = A; // Stay in A if in=0
                else
                    next_state = B; // Transition to B if in=1
            end
            B: begin
                // State B transitions
                if (in == 1'b0)
                    next_state = C; // Transition to C if in=0
                else
                    next_state = B; // Stay in B if in=1
            end
            C: begin
                // State C transitions
                if (in == 1'b0)
                    next_state = A; // Transition to A if in=0
                else
                    next_state = D; // Transition to D if in=1
            end
            D: begin
                // State D transitions
                if (in == 1'b0)
                    next_state = C; // Transition to C if in=0
                else
                    next_state = B; // Transition to B if in=1
            end
            default: next_state = A; // Default to state A
        endcase
    end

    // Step 6: Output Logic
    always @(*) begin
        case (current_state)
            D: out = 1'b1; // Output 1 in State D
            default: out = 1'b0; // Output 0 in all other states
        endcase
    end

endmodule