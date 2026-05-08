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

    // Step 2: State Register Declaration
    reg [2:0] state;
    reg [2:0] next_state; // Next state computation

    // Step 4: State Transition Logic
    always @(posedge clk or posedge reset) begin
        if (reset)
            state <= STATE_000; // Reset to state 000
        else
            state <= next_state; // Update state to next_state
    end

    // Step 5: Next State Logic and Output Logic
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
            end
            STATE_001: begin
                // Implementing state transitions for STATE_001
                if (x == 0)
                    next_state = STATE_001;
                else
                    next_state = STATE_100;
            end
            STATE_010: begin
                // Implementing state transitions for STATE_010
                if (x == 0)
                    next_state = STATE_010;
                else
                    next_state = STATE_001;
            end
            STATE_011: begin
                // Implementing state transitions for STATE_011
                if (x == 0)
                    next_state = STATE_001;
                else
                    next_state = STATE_010;
                z = 1; // Output logic for STATE_011
            end
            STATE_100: begin
                // Implementing state transitions for STATE_100
                if (x == 0)
                    next_state = STATE_011;
                else
                    next_state = STATE_100;
                z = 1; // Output logic for STATE_100
            end
        endcase
    end

endmodule