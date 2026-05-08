module TopModule (
    input wire clk,
    input wire reset,
    input wire x,
    output reg z
);

    // Parameters for state encoding
    parameter STATE_000 = 3'b000;
    parameter STATE_001 = 3'b001;
    parameter STATE_010 = 3'b010;
    parameter STATE_011 = 3'b011;
    parameter STATE_100 = 3'b100;

    // State registers
    reg [2:0] state, next_state; // Current state and next state

    // State Transition Logic
    always @(posedge clk or posedge reset) begin
        if (reset)
            state <= STATE_000; // Reset to initial state
        else
            state <= next_state; // Transition to the next state
    end

    // Next State Logic and Output Logic
    always @(*) begin
        // Default assignments to avoid latches
        next_state = state;
        z = 0;

        case (state)
            STATE_000: begin
                if (x == 0)
                    next_state = STATE_000;
                else
                    next_state = STATE_001;
                z = 0; // Correctly set z = 0 for STATE_000
            end
            STATE_001: begin
                if (x == 0)
                    next_state = STATE_001;
                else
                    next_state = STATE_100;
                z = 0; // Correctly set z = 0 for STATE_001
            end
            STATE_010: begin
                if (x == 0)
                    next_state = STATE_010;
                else
                    next_state = STATE_001;
                z = 0; // Correctly set z = 0 for STATE_010
            end
            STATE_011: begin
                if (x == 0)
                    next_state = STATE_001;
                else
                    next_state = STATE_010;
                z = 1; // Correctly set z = 1 for STATE_011
            end
            STATE_100: begin
                if (x == 0)
                    next_state = STATE_011;
                else
                    next_state = STATE_100;
                z = 1; // Correctly set z = 1 for STATE_100
            end
        endcase
    end

endmodule