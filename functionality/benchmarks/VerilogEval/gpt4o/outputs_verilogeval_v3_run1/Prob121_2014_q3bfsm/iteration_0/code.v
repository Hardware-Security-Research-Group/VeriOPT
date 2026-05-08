module TopModule (
    input clk,
    input reset,
    input x,
    output reg z
);

    // Step 1: Define state encoding using parameters
    parameter STATE_000 = 3'b000;
    parameter STATE_001 = 3'b001;
    parameter STATE_010 = 3'b010;
    parameter STATE_011 = 3'b011;
    parameter STATE_100 = 3'b100;

    // Step 2: Declare registers for current and next state
    reg [2:0] current_state;
    reg [2:0] next_state;

    // Step 3: State transition logic
    always @(*) begin
        case (current_state)
            STATE_000: begin
                // Transition for STATE_000
                if (x == 0)
                    next_state = STATE_000;
                else
                    next_state = STATE_001;
            end
            STATE_001: begin
                // Transition for STATE_001
                if (x == 0)
                    next_state = STATE_001;
                else
                    next_state = STATE_100;
            end
            STATE_010: begin
                // Transition for STATE_010
                if (x == 0)
                    next_state = STATE_010;
                else
                    next_state = STATE_001;
            end
            STATE_011: begin
                // Transition for STATE_011
                if (x == 0)
                    next_state = STATE_001;
                else
                    next_state = STATE_010;
            end
            STATE_100: begin
                // Transition for STATE_100
                if (x == 0)
                    next_state = STATE_011;
                else
                    next_state = STATE_100;
            end
            default: next_state = STATE_000;
        endcase
    end

    // Step 4: Update the current state with synchronous reset
    always @(posedge clk) begin
        if (reset) begin
            current_state <= STATE_000; // Reset to initial state
        end else begin
            current_state <= next_state; // Update current state
        end
    end

    // Step 5: Output logic for z based on current state
    always @(*) begin
        case (current_state)
            STATE_011: z = 1;
            STATE_100: z = 1;
            default: z = 0;
        endcase
    end

endmodule