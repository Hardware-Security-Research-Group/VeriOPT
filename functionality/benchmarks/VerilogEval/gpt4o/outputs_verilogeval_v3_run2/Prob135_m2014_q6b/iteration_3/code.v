module TopModule (
    input clk,        // Clock signal
    input rst_n,      // Active low reset signal
    input w,          // Input signal for state transitions
    output reg Y1     // Output signal
);

    // Parameters for state encoding
    parameter A = 3'b000;
    parameter B = 3'b001;
    parameter C = 3'b010;
    parameter D = 3'b011;
    parameter E = 3'b100;
    parameter F = 3'b101;

    // Register to hold the current state
    reg [2:0] current_state;
    reg [2:0] next_state;

    // Always block for state transition logic
    always @(*) begin
        case (current_state)
            // From state A
            A: begin
                if (w == 0)
                    next_state = B;  // Transition to B
                else
                    next_state = A;  // Stay at A
            end

            // From state B
            B: begin
                if (w == 0)
                    next_state = C;  // Transition to C
                else
                    next_state = D;  // Transition to D
            end

            // From state C
            C: begin
                if (w == 0)
                    next_state = E;  // Transition to E
                else
                    next_state = D;  // Transition to D
            end

            // From state D
            D: begin
                if (w == 0)
                    next_state = F;  // Transition to F
                else
                    next_state = A;  // Transition to A
            end

            // From state E
            E: begin
                if (w == 0)
                    next_state = E;  // Stay at E
                else
                    next_state = D;  // Transition to D
            end

            // From state F
            F: begin
                if (w == 0)
                    next_state = C;  // Transition to C
                else
                    next_state = D;  // Transition to D
            end

            default: next_state = A;  // Default to A in invalid state
        endcase
    end

    // Always block to update the current state
    // Handles state updates on clock edge and initializes on reset
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            current_state <= A;  // Initialize to state A on reset
        else
            current_state <= next_state;  // Update current state
    end

    // Output logic
    // Assign the output Y1 as the second bit of the current state
    always @(*) begin
        Y1 = current_state[1];
    end

endmodule