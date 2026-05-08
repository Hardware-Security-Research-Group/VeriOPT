module TopModule (
    input clk,
    input reset,
    input in,
    output out
);

// Step 2: State Encoding
parameter STATE_B = 1'b0;
parameter STATE_A = 1'b1;

// Step 3: Registers for Current and Next State
reg current_state, next_state;

// Step 4: State Transition Logic
always @(posedge clk) begin
    if (reset) begin
        // If reset is active, set current_state to STATE_B
        current_state <= STATE_B;
    end else begin
        // Update current_state to next_state
        current_state <= next_state;
    end
end

// Step 5: Next State Logic
always @(*) begin
    case (current_state)
        STATE_B: begin
            if (in == 0) begin
                // Transition to STATE_A
                next_state = STATE_A;
            end else begin
                // Remain in STATE_B
                next_state = STATE_B;
            end
        end
        STATE_A: begin
            if (in == 0) begin
                // Transition to STATE_B
                next_state = STATE_B;
            end else begin
                // Remain in STATE_A
                next_state = STATE_A;
            end
        end
        default: begin
            // Default case to avoid latches
            next_state = STATE_B;
        end
    endcase
end

// Step 6: Output Logic
assign out = (current_state == STATE_B) ? 1'b1 : 1'b0;

endmodule