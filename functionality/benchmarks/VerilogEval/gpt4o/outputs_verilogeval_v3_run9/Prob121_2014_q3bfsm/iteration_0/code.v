module TopModule (
    input clk,       // Clock signal
    input reset,     // Synchronous active high reset
    input x,         // Input signal
    output reg z     // Output signal
);

    // Step 1: Define state encoding using parameters
    parameter STATE_000 = 3'b000;
    parameter STATE_001 = 3'b001;
    parameter STATE_010 = 3'b010;
    parameter STATE_011 = 3'b011;
    parameter STATE_100 = 3'b100;

    // Step 2: Declare registers for current and next state
    reg [2:0] current_state, next_state;

    // Step 3: State transition logic with synchronous reset
    always @(posedge clk) begin
        if (reset) begin
            // Reset the current state to STATE_000
            current_state <= STATE_000;
        end else begin
            // Update current state with the next state
            current_state <= next_state;
        end
    end

    // Step 4: Next state logic based on current state and input x
    always @(*) begin
        case (current_state)
            STATE_000: begin
                if (x == 0)
                    next_state = STATE_000;
                else
                    next_state = STATE_001;
            end
            STATE_001: begin
                if (x == 0)
                    next_state = STATE_001;
                else
                    next_state = STATE_100;
            end
            STATE_010: begin
                if (x == 0)
                    next_state = STATE_010;
                else
                    next_state = STATE_001;
            end
            STATE_011: begin
                if (x == 0)
                    next_state = STATE_001;
                else
                    next_state = STATE_010;
            end
            STATE_100: begin
                if (x == 0)
                    next_state = STATE_011;
                else
                    next_state = STATE_100;
            end
            default: next_state = STATE_000; // Default state
        endcase
    end

    // Step 5: Output logic based on current state
    always @(*) begin
        case (current_state)
            STATE_000, STATE_001, STATE_010: z = 0;
            STATE_011, STATE_100: z = 1;
            default: z = 0; // Default output
        endcase
    end

endmodule