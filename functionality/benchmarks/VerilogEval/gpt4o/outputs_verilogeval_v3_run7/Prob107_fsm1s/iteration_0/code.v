module TopModule (
    input clk,
    input reset,
    input in,
    output reg out
);

// Step 1: State Encoding
parameter STATE_B = 1'b0;
parameter STATE_A = 1'b1;

// Step 2: State Registers
reg current_state;
reg next_state;

// Step 2: State Register Implementation
always @(posedge clk) begin
    // Synchronous reset
    if (reset) begin
        current_state <= STATE_B;  // Initial state is STATE_B
    end else begin
        current_state <= next_state;  // Update the current state
    end
end

// Step 3: Next State Logic
always @(*) begin
    case (current_state)
        STATE_B: begin
            if (in == 1'b0) begin
                next_state = STATE_A;  // Transition to STATE_A
            end else begin
                next_state = STATE_B;  // Stay in STATE_B
            end
        end
        STATE_A: begin
            if (in == 1'b0) begin
                next_state = STATE_B;  // Transition to STATE_B
            end else begin
                next_state = STATE_A;  // Stay in STATE_A
            end
        end
        default: begin
            next_state = STATE_B;  // Default to STATE_B
        end
    endcase
end

// Step 4: Output Logic
always @(*) begin
    case (current_state)
        STATE_B: out = 1'b1;  // Output is 1 in STATE_B
        STATE_A: out = 1'b0;  // Output is 0 in STATE_A
        default: out = 1'b1;  // Default output
    endcase
end

endmodule