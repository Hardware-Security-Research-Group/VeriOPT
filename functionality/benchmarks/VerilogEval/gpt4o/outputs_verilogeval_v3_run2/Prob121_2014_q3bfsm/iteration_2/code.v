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
    reg [2:0] state;
    reg [2:0] next_state; // Next state computation

    // State Transition Logic
    always @(posedge clk or posedge reset) begin
        if (reset)
            state <= STATE_000; // Fix: Ensure synchronous reset to state 000
        else
            state <= next_state; // Update state to next_state
    end

    // Next State Logic and Output Logic
    always @(*) begin
        // Default assignments to avoid latches
        next_state = state;
        z = 0;

        case (state)
            STATE_000: begin
                // Implementing state transitions for STATE_000
                if (x == 0)
                    next_state = STATE_000;
                else
                    next_state = STATE_001;
                z = 0; // Double-check: Explicitly set z = 0
            end
            STATE_001: begin
                // Implementing state transitions for STATE_001
                if (x == 0)
                    next_state = STATE_001;
                else
                    next_state = STATE_100;
                z = 0; // Double-check: Explicitly set z = 0
            end
            STATE_010: begin
                // Implementing state transitions for STATE_010
                if (x == 0)
                    next_state = STATE_010;
                else
                    next_state = STATE_001;
                z = 0; // Double-check: Explicitly set z = 0
            end
            STATE_011: begin
                // Implementing state transitions for STATE_011
                if (x == 0)
                    next_state = STATE_001;
                else
                    next_state = STATE_010;
                z = 1; // Double-check: Ensure z = 1 for state 011
            end
            STATE_100: begin
                // Implementing state transitions for STATE_100
                if (x == 0)
                    next_state = STATE_011;
                else
                    next_state = STATE_100;
                z = 1; // Double-check: Ensure z = 1 for state 100
            end
        endcase
    end

endmodule