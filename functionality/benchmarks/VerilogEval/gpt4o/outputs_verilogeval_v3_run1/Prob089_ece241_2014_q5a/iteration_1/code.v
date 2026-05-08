module TopModule (
    input clk,
    input areset,
    input x,
    output reg z
);

// Define states for the state machine
parameter IDLE = 2'b00;
parameter FLIP = 2'b01;
parameter PASS = 2'b10;

// Registers to hold the current and next state
reg [1:0] state, next_state;

// Asynchronous Reset Logic
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // Fix: Reset state to IDLE and output z to 0
        state <= IDLE;
        z <= 0;
    end else begin
        // Fix: Update current state with next_state
        state <= next_state;
    end
end

// State Transition Logic
always @(*) begin
    case (state)
        IDLE: begin
            // Fix: Move to FLIP when reset is released
            next_state = FLIP;
            // Fix: Initialize output z to 0 in IDLE state
            z = 0;
        end
        FLIP: begin
            // Fix: Transition to PASS and toggle z if x is high
            next_state = PASS;
            // Fix: Complement the input x in FLIP state
            z = ~x;
        end
        PASS: begin
            // Fix: Stay in PASS to handle subsequent bits
            next_state = FLIP;
            // Fix: Pass the bit in PASS state
            z = x;
        end
    endcase
end

endmodule