module TopModule (
    input  clk,      // Clock input
    input  areset,   // Asynchronous reset input
    input  in,       // Input signal
    output reg out   // Output signal
);

    // Define state parameters
    parameter STATE_A = 1'b0;
    parameter STATE_B = 1'b1;

    // State registers
    reg current_state, next_state;

    // Step 2: Asynchronous Reset and State Transition Logic
    always @(posedge clk or posedge areset) begin
        if (areset) begin
            // If areset is high, reset to STATE_B
            current_state <= STATE_B;
        end else begin
            // Otherwise, update the current state to the next state
            current_state <= next_state;
        end
    end

    // Step 3: Next State Logic
    always @(*) begin
        case (current_state)
            STATE_B: begin
                if (in == 1'b0) begin
                    next_state = STATE_A; // Transition to STATE_A
                end else begin
                    next_state = STATE_B; // Remain in STATE_B
                end
            end
            STATE_A: begin
                if (in == 1'b0) begin
                    next_state = STATE_B; // Transition to STATE_B
                end else begin
                    next_state = STATE_A; // Remain in STATE_A
                end
            end
            default: begin
                next_state = STATE_B; // Default to STATE_B
            end
        endcase
    end

    // Step 4: Output Logic
    always @(*) begin
        case (current_state)
            STATE_A: out = 1'b0; // Output 0 in STATE_A
            STATE_B: out = 1'b1; // Output 1 in STATE_B
            default: out = 1'b1; // Default output
        endcase
    end

endmodule