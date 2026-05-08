module TopModule (
    input clk,
    input areset,
    input x,
    output reg z
);

// Step 2: State Parameters for one-hot encoding
parameter STATE_A = 2'b01;
parameter STATE_B = 2'b10;

// Step 3: State Register Declaration
reg [1:0] state, next_state;

// Step 4: Asynchronous Reset Logic
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // Reset state to STATE_A
        state <= STATE_A;
    end else begin
        // Update state with next_state
        state <= next_state;
    end
end

// Step 5: Next State Logic
always @(*) begin
    case (state)
        STATE_A: begin
            if (x == 0) begin
                next_state = STATE_A; // Stay in STATE_A
            end else begin
                next_state = STATE_B; // Transition to STATE_B
            end
        end
        STATE_B: begin
            if (x == 0) begin
                next_state = STATE_B; // Stay in STATE_B
            end else begin
                next_state = STATE_B; // Stay in STATE_B
            end
        end
        default: begin
            next_state = STATE_A; // Default to STATE_A for safety
        end
    endcase
end

// Step 6: Output Logic
always @(*) begin
    case (state)
        STATE_A: begin
            z = (x == 1) ? 1 : 0; // Output logic for STATE_A
        end
        STATE_B: begin
            z = (x == 0) ? 1 : 0; // Output logic for STATE_B
        end
        default: begin
            z = 0; // Default output
        end
    endcase
end

endmodule