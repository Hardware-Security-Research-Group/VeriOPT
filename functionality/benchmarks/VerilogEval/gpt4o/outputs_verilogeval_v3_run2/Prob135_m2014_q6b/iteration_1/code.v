module TopModule (
    input [2:0] y,  // Current state input
    input w,        // Input signal
    output Y1       // Output signal
);

    // Parameters for state encoding
    parameter A = 3'b000;
    parameter B = 3'b001;
    parameter C = 3'b010;
    parameter D = 3'b011;
    parameter E = 3'b100;
    parameter F = 3'b101;

    // Registers to hold the current and next state
    reg [2:0] current_state;
    reg [2:0] next_state;

    // Assign the output Y1 as the second bit of the current state
    assign Y1 = current_state[1];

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

    // Clock signal and reset signal implementation
    reg clk;
    reg rst_n;

    // Always block to update the current state
    // Fix: Change sensitivity to posedge clk and negedge rst_n
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            current_state <= A;  // Fix: Initialize to state A on reset
        else
            current_state <= next_state;  // Update current state
    end

endmodule