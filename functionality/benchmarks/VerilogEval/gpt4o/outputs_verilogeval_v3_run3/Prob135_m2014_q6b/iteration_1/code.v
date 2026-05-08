module TopModule (
    input clk,      // Clock signal for proper synchronization
    input rst_n,    // Reset signal for initializing the FSM
    input [2:0] y,  // 3-bit input to represent current state (not used directly)
    input w,        // 1-bit input for state transition
    output Y1       // Output which is the second bit of the current state
);

    // State encoding using parameters
    parameter A = 3'b000;
    parameter B = 3'b001;
    parameter C = 3'b010;
    parameter D = 3'b011;
    parameter E = 3'b100;
    parameter F = 3'b101;

    // Registers to hold the current and next state
    reg [2:0] current_state;
    reg [2:0] next_state;

    // Output logic: Y1 is derived from the second bit of the current state
    assign Y1 = current_state[1];

    // State transition logic
    always @(*) begin
        case (current_state)
            A: begin
                // From state A
                if (w == 0)
                    next_state = B;  // Transition to B
                else
                    next_state = A;  // Stay in A
            end

            B: begin
                // From state B
                if (w == 0)
                    next_state = C;  // Transition to C
                else
                    next_state = D;  // Transition to D
            end

            C: begin
                // From state C
                if (w == 0)
                    next_state = E;  // Transition to E
                else
                    next_state = D;  // Transition to D
            end

            D: begin
                // From state D
                if (w == 0)
                    next_state = F;  // Transition to F
                else
                    next_state = A;  // Transition to A
            end

            E: begin
                // From state E
                if (w == 0)
                    next_state = E;  // Stay in E
                else
                    next_state = D;  // Transition to D
            end

            F: begin
                // From state F
                if (w == 0)
                    next_state = C;  // Transition to C
                else
                    next_state = D;  // Transition to D
            end

            default: next_state = A;  // Default state
        endcase
    end

    // State update logic
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            current_state <= A;  // Reset to initial state A
        else
            current_state <= next_state;  // Update to next state
    end

endmodule