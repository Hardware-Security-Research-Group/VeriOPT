module TopModule (
    input clk,
    input reset,
    input x,
    output reg z
);

    // Parameters to define state encoding
    parameter STATE_000 = 3'b000;
    parameter STATE_001 = 3'b001;
    parameter STATE_010 = 3'b010;
    parameter STATE_011 = 3'b011;
    parameter STATE_100 = 3'b100;

    // Register to hold the current and next state
    reg [2:0] state, next_state;

    // State Transition Logic
    always @(posedge clk) begin
        if (reset) begin
            // Step 2: If reset is asserted, set state to STATE_000
            state <= STATE_000;
        end else begin
            // Step 2: Otherwise, update state with next_state
            state <= next_state;
        end
    end

    // Next State Logic
    always @(*) begin
        // Step 3: Determine next state based on current state and input x
        case (state)
            STATE_000: begin
                // If x == 0, next_state = STATE_000; if x == 1, next_state = STATE_001
                if (x == 0) next_state = STATE_000;
                else next_state = STATE_001;
            end
            STATE_001: begin
                // If x == 0, next_state = STATE_001; if x == 1, next_state = STATE_100
                if (x == 0) next_state = STATE_001;
                else next_state = STATE_100;
            end
            STATE_010: begin
                // If x == 0, next_state = STATE_010; if x == 1, next_state = STATE_001
                if (x == 0) next_state = STATE_010;
                else next_state = STATE_001;
            end
            STATE_011: begin
                // If x == 0, next_state = STATE_001; if x == 1, next_state = STATE_010
                if (x == 0) next_state = STATE_001;
                else next_state = STATE_010;
            end
            STATE_100: begin
                // If x == 0, next_state = STATE_011; if x == 1, next_state = STATE_100
                if (x == 0) next_state = STATE_011;
                else next_state = STATE_100;
            end
            default: next_state = STATE_000; // Default case to ensure safe state transition
        endcase
    end

    // Output Logic
    always @(*) begin
        // Step 4: Set output z based on the current state
        case (state)
            STATE_000, STATE_001, STATE_010: z = 1'b0; // Output 0
            STATE_011, STATE_100: z = 1'b1; // Output 1
            default: z = 1'b0; // Default output
        endcase
    end

endmodule