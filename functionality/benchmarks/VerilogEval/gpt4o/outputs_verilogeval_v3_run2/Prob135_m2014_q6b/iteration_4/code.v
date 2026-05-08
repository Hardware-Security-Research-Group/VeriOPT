module TopModule (
    input clk,        // Clock signal
    input rst_n,      // Active low reset signal
    input [2:0] y,    // Current state input provided by the testbench
    input w,          // Input signal for state transitions
    output reg Y1     // Output signal
);

    // Register to hold the current state
    reg [2:0] current_state;
    reg [2:0] next_state;

    // Always block for state transition logic
    always @(*) begin
        case (current_state)
            // From state A
            3'b000: begin
                if (w == 0)
                    next_state = 3'b001;  // Transition to B
                else
                    next_state = 3'b000;  // Stay at A
            end

            // From state B
            3'b001: begin
                if (w == 0)
                    next_state = 3'b010;  // Transition to C
                else
                    next_state = 3'b011;  // Transition to D
            end

            // From state C
            3'b010: begin
                if (w == 0)
                    next_state = 3'b100;  // Transition to E
                else
                    next_state = 3'b011;  // Transition to D
            end

            // From state D
            3'b011: begin
                if (w == 0)
                    next_state = 3'b101;  // Transition to F
                else
                    next_state = 3'b000;  // Transition to A
            end

            // From state E
            3'b100: begin
                if (w == 0)
                    next_state = 3'b100;  // Stay at E
                else
                    next_state = 3'b011;  // Transition to D
            end

            // From state F
            3'b101: begin
                if (w == 0)
                    next_state = 3'b010;  // Transition to C
                else
                    next_state = 3'b011;  // Transition to D
            end

            default: next_state = 3'b000;  // Default to A in invalid state
        endcase
    end

    // Always block to update the current state
    // Handles state updates on clock edge and initializes on reset
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            current_state <= y;  // Initialize to state from input y on reset
        else
            current_state <= next_state;  // Update current state
    end

    // Output logic
    // Assign the output Y1 as the second bit of the current state
    always @(*) begin
        Y1 = current_state[1];
    end

endmodule