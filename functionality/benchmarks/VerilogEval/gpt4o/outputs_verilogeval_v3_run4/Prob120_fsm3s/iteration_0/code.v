module TopModule (
    input clk,
    input reset,
    input in,
    output reg out
);

// Step 2: Define State Encoding
parameter STATE_A = 2'b00;
parameter STATE_B = 2'b01;
parameter STATE_C = 2'b10;
parameter STATE_D = 2'b11;

// Step 1: Registers to hold current and next state
reg [1:0] current_state, next_state;

// Step 3: State Register Logic
always @(posedge clk) begin
    if (reset) begin
        // Implement synchronous active high reset logic
        current_state <= STATE_A; // Reset to STATE_A
    end else begin
        // Update current state
        current_state <= next_state;
    end
end

// Step 4: Next State Logic
always @(*) begin
    case (current_state)
        STATE_A: begin
            if (in == 1'b0)
                next_state = STATE_A; // Stay in STATE_A
            else
                next_state = STATE_B; // Transition to STATE_B
        end
        STATE_B: begin
            if (in == 1'b0)
                next_state = STATE_C; // Transition to STATE_C
            else
                next_state = STATE_B; // Stay in STATE_B
        end
        STATE_C: begin
            if (in == 1'b0)
                next_state = STATE_A; // Transition to STATE_A
            else
                next_state = STATE_D; // Transition to STATE_D
        end
        STATE_D: begin
            if (in == 1'b0)
                next_state = STATE_C; // Transition to STATE_C
            else
                next_state = STATE_B; // Transition to STATE_B
        end
        default: next_state = STATE_A; // Default state
    endcase
end

// Step 5: Output Logic
always @(*) begin
    case (current_state)
        STATE_D: out = 1'b1; // Output 1 in STATE_D
        default: out = 1'b0; // Output 0 in all other states
    endcase
end

endmodule