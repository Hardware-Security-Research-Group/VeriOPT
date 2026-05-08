module TopModule (
    input clk,
    input areset,
    input in,
    output reg out
);

    // Step 2: State Enumeration
    localparam STATE_A = 1'b0;
    localparam STATE_B = 1'b1;

    // Step 3: State Register Declaration
    reg state, next_state;

    // Step 4: Asynchronous Reset and State Transition Logic
    always @(posedge clk or posedge areset) begin
        if (areset) begin
            // Reset Condition: Set state to STATE_B
            state <= STATE_B;
        end else begin
            // Update the current state to the next state on the rising edge of clk
            state <= next_state;
        end
    end

    // Step 4 (continued): State Transition Logic
    always @(*) begin
        case (state)
            STATE_B: begin
                // If in is 0, transition to STATE_A; if 1, remain in STATE_B
                if (in == 1'b0) begin
                    next_state = STATE_A;
                end else begin
                    next_state = STATE_B;
                end
            end
            STATE_A: begin
                // If in is 0, transition to STATE_B; if 1, remain in STATE_A
                if (in == 1'b0) begin
                    next_state = STATE_B;
                end else begin
                    next_state = STATE_A;
                end
            end
        endcase
    end

    // Step 6: Output Logic
    always @(*) begin
        case (state)
            STATE_B: out = 1'b1;  // Output 1 in STATE_B
            STATE_A: out = 1'b0;  // Output 0 in STATE_A
        endcase
    end

endmodule