module TopModule (
    input clk,
    input reset,
    output reg shift_ena
);

// State Declaration
// Step 2: Define parameters for FSM states
parameter IDLE = 3'b000, 
          ENABLE_1 = 3'b001,
          ENABLE_2 = 3'b010,
          ENABLE_3 = 3'b011,
          ENABLE_4 = 3'b100;

// Step 3: Declare registers for current state and next state
reg [2:0] state, next_state;

// Step 4: Sequential logic for state transition
always @(posedge clk) begin
    if (reset) begin
        state <= ENABLE_1; // Start enable sequence on reset
    end else begin
        state <= next_state; // Transition to the next state
    end
end

// Step 5: Combinational logic for next state
always @(*) begin
    case (state)
        IDLE: begin
            if (reset) begin
                next_state = ENABLE_1; // Transition to ENABLE_1 on reset
            end else begin
                next_state = IDLE; // Remain in IDLE otherwise
            end
        end
        ENABLE_1: next_state = ENABLE_2; // Transition to ENABLE_2
        ENABLE_2: next_state = ENABLE_3; // Transition to ENABLE_3
        ENABLE_3: next_state = ENABLE_4; // Transition to ENABLE_4
        ENABLE_4: next_state = IDLE;     // Return to IDLE after ENABLE_4
        default: next_state = IDLE;      // Default state
    endcase
end

// Step 6: Output logic for shift_ena
always @(*) begin
    case (state)
        ENABLE_1, ENABLE_2, ENABLE_3, ENABLE_4: shift_ena = 1; // Enable signal
        default: shift_ena = 0; // Disable signal in IDLE
    endcase
end

endmodule