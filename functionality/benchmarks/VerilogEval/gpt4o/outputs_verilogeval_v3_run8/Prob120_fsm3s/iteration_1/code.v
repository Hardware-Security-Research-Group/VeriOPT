module TopModule(
    input clk,         // Clock input
    input reset,       // Synchronous active high reset
    input in,          // Input signal
    output reg out     // Output signal
);

    // Parameters representing the states
    parameter A = 2'b00;
    parameter B = 2'b01;
    parameter C = 2'b10;
    parameter D = 2'b11;

    // Register to hold the current state and next state
    reg [1:0] current_state, next_state;

    // State Register Logic
    // Update the current state on the positive edge of the clock
    // Ensure that reset is correctly applied and the state is set to A
    always @(posedge clk) begin
        if (reset) begin
            current_state <= A; // On reset, set the current state to A
        end
        else begin
            current_state <= next_state; // Otherwise, update the current state to the next state
        end
    end

    // Next State Logic
    // Determine the next state based on the current state and input
    always @(*) begin
        case (current_state)
            A: next_state = (in == 1'b0) ? A : B; // Transition logic for state A
            B: next_state = (in == 1'b0) ? C : B; // Transition logic for state B
            C: next_state = (in == 1'b0) ? A : D; // Transition logic for state C
            D: next_state = (in == 1'b0) ? C : B; // Transition logic for state D
            default: next_state = A; // Default state transition
        endcase
    end

    // Output Logic
    // Determine the output based on the current state
    // Ensure correct output assignment for each state
    always @(*) begin
        case (current_state)
            A, B, C: out = 1'b0; // Output logic for states A, B, C
            D: out = 1'b1;       // Output logic for state D
            default: out = 1'b0; // Default output
        endcase
    end

endmodule