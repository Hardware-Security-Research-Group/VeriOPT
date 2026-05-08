module TopModule (
    input clk,
    input reset,
    output reg shift_ena
);

// Step 1: Define States
parameter IDLE = 1'b0, ASSERT = 1'b1;

// Step 2: Declare Registers and Wires
reg state, next_state;
reg [2:0] counter; // 3-bit counter to count up to 4

// Step 3: State Transition Logic
always @(posedge clk) begin
    if (reset) begin
        // Transition to ASSERT state on reset
        state <= ASSERT;
        counter <= 3'd0; // Reset the counter
    end else begin
        state <= next_state; // Move to the next state
    end
end

// Step 4: Next State Logic
always @(*) begin
    case (state)
        IDLE: begin
            if (reset) begin
                // Move to ASSERT state if reset is high
                next_state = ASSERT;
            end else begin
                // Stay in IDLE state
                next_state = IDLE;
            end
        end
        ASSERT: begin
            if (counter < 4) begin
                // Stay in ASSERT state if counter is less than 4
                next_state = ASSERT;
            end else begin
                // Move to IDLE state after 4 cycles
                next_state = IDLE;
            end
        end
    endcase
end

// Step 5: Output Logic
always @(*) begin
    if (state == ASSERT) begin
        // Assert shift_ena in ASSERT state
        shift_ena = 1'b1;
    end else begin
        // Deassert shift_ena in other states
        shift_ena = 1'b0;
    end
end

// Step 6: Counter Logic
always @(posedge clk) begin
    if (reset || state == IDLE) begin
        // Reset counter in IDLE state or on reset
        counter <= 3'd0;
    end else if (state == ASSERT) begin
        // Increment counter in ASSERT state
        counter <= counter + 1'b1;
    end
end

endmodule