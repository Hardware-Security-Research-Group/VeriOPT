module TopModule (
    input  clk,
    input  areset,
    input  x,
    output reg z
);

    // Step 2: Define states using one-hot encoding.
    parameter STATE_A = 2'b01;
    parameter STATE_B = 2'b10;

    // Step 3: Declare state registers.
    reg [1:0] current_state, next_state;

    // Step 4: State transition logic.
    always @(posedge clk or posedge areset) begin
        if (areset) begin
            // Reset to initial state.
            current_state <= STATE_A;
        end else begin
            // Update current state to next state.
            current_state <= next_state;
        end
    end

    // Step 5: Next state logic.
    always @(*) begin
        case (current_state)
            STATE_A: begin
                if (x == 0) begin
                    next_state = STATE_A; // Stay in STATE_A.
                end else begin
                    next_state = STATE_B; // Transition to STATE_B.
                end
            end
            STATE_B: begin
                if (x == 0) begin
                    next_state = STATE_B; // Stay in STATE_B.
                end else begin
                    next_state = STATE_B; // Stay in STATE_B.
                end
            end
            default: next_state = STATE_A; // Default to STATE_A.
        endcase
    end

    // Step 6: Output logic.
    always @(*) begin
        case (current_state)
            STATE_A: begin
                if (x == 0) begin
                    z = 0; // Output 0 in STATE_A with x=0.
                end else begin
                    z = 1; // Output 1 in STATE_A with x=1.
                end
            end
            STATE_B: begin
                if (x == 0) begin
                    z = 1; // Output 1 in STATE_B with x=0.
                end else begin
                    z = 0; // Output 0 in STATE_B with x=1.
                end
            end
            default: z = 0; // Default output.
        endcase
    end

endmodule