module TopModule (
    input clk,
    input reset,
    input x,
    output reg z
);

    // Parameters for state encoding
    parameter STATE_000 = 3'b000;
    parameter STATE_001 = 3'b001;
    parameter STATE_010 = 3'b010;
    parameter STATE_011 = 3'b011;
    parameter STATE_100 = 3'b100;
    
    // Registers to hold the current state and next state
    reg [2:0] state, next_state;

    // Step 2: State Register Logic
    always @(posedge clk) begin
        if (reset) begin
            // If reset is active, set state to STATE_000
            state <= STATE_000;
        end else begin
            // Otherwise, update state to next_state
            state <= next_state;
        end
    end

    // Step 3: Next State Logic
    always @(*) begin
        case (state)
            STATE_000: begin
                // For STATE_000
                if (x == 0) 
                    next_state = STATE_000; // Remain in STATE_000
                else 
                    next_state = STATE_001; // Transition to STATE_001
            end
            STATE_001: begin
                // For STATE_001
                if (x == 0) 
                    next_state = STATE_001; // Remain in STATE_001
                else 
                    next_state = STATE_100; // Transition to STATE_100
            end
            STATE_010: begin
                // For STATE_010
                if (x == 0) 
                    next_state = STATE_010; // Remain in STATE_010
                else 
                    next_state = STATE_001; // Transition to STATE_001
            end
            STATE_011: begin
                // For STATE_011
                if (x == 0) 
                    next_state = STATE_001; // Transition to STATE_001
                else 
                    next_state = STATE_010; // Remain in STATE_010
            end
            STATE_100: begin
                // For STATE_100
                if (x == 0) 
                    next_state = STATE_011; // Transition to STATE_011
                else 
                    next_state = STATE_100; // Remain in STATE_100
            end
            default: next_state = STATE_000; // Default case for safety
        endcase
    end

    // Step 4: Output Logic
    always @(*) begin
        case (state)
            STATE_000, STATE_001, STATE_010: z = 0; // Set z to 0 for these states
            STATE_011, STATE_100: z = 1; // Set z to 1 for these states
            default: z = 0; // Default case for safety
        endcase
    end

endmodule