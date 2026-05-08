module TopModule (
    input clk,
    input reset,
    output reg shift_ena
);

// Step 1: Parameters for FSM states
parameter IDLE = 1'b0;
parameter SHIFTING = 1'b1;

// Step 2: Registers for FSM state and shift counter
reg state, next_state;
reg [2:0] shift_counter;  // 3-bit counter to count up to 4

// Step 3: State Transition Logic with Synchronous Reset
always @(posedge clk) begin
    if (reset) begin
        // Fix: Ensure initial state is properly set on reset
        state <= SHIFTING;
        shift_counter <= 3'b000;  // Reset the counter
    end else begin
        // Update the state based on next_state logic
        state <= next_state;
    end
end

// Step 4: Output Logic and Next State Logic
always @(*) begin
    case (state)
        IDLE: begin
            // In IDLE state, shift_ena should be 0
            shift_ena = 1'b0;
            if (reset) begin
                // Fix: Transition to SHIFTING on reset
                next_state = SHIFTING;
                shift_counter = 3'b000;  // Reset counter on entering SHIFTING
            end else begin
                next_state = IDLE;
            end
        end

        SHIFTING: begin
            // In SHIFTING state, assert shift_ena and increment counter
            shift_ena = 1'b1;
            if (shift_counter == 3'd3) begin
                // Fix: Transition to IDLE after exactly 4 cycles
                next_state = IDLE;
                shift_counter = 3'b000;  // Reset counter
            end else begin
                shift_counter = shift_counter + 1'b1;  // Increment counter
                next_state = SHIFTING;
            end
        end
    endcase
end

endmodule