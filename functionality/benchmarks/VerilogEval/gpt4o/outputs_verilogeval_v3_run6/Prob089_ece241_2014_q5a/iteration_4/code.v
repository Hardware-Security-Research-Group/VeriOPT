module TopModule (
    input clk,
    input areset,
    input x,
    output reg z
);

// Define state parameters for the Moore state machine
parameter IDLE = 1'b0, COMPLEMENT = 1'b1;

// Register Declarations
reg state, next_state; // Current and next state registers
reg carry; // Carry bit for the 2's complement operation

// State Transition Logic
always @(posedge clk or negedge areset) begin
    if (!areset)
        state <= IDLE; // On reset, move to IDLE state
    else
        state <= next_state; // Otherwise, update state to next_state
end

// Next State Logic
always @(*) begin
    case (state)
        IDLE: begin
            next_state = COMPLEMENT; // Start complementing when not in reset
        end

        COMPLEMENT: begin
            next_state = COMPLEMENT; // Stay in COMPLEMENT state
        end

        default: next_state = IDLE; // Default to IDLE state
    endcase
end

// Output Logic and Carry Calculation
always @(posedge clk or negedge areset) begin
    if (!areset) begin
        z <= 0; // Reset output z
        carry <= 1; // Initialize carry to 1 for 2's complement
    end else if (state == COMPLEMENT) begin
        // Fix: Calculate 2's complement bit and manage carry
        z <= x ^ carry; // XOR input with carry to calculate complement
        if (x == 0)
            carry <= carry; // Maintain carry if x is 0
        else
            carry <= 0; // Reset carry if x is 1
    end
end

endmodule