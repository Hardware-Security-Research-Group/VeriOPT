module TopModule (
    input clk,
    input areset,
    input x,
    output reg z
);

// Define states for the state machine
parameter IDLE = 1'b0, COMPLEMENT = 1'b1;

// Declare necessary registers
reg state, next_state;
reg [7:0] shift_reg; // Fix: Ensure shift register is used correctly
reg carry;

// State Machine Initialization and Reset Logic
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // On reset, initialize the state to IDLE and set registers
        state <= IDLE;
        shift_reg <= 8'b0;
        carry <= 1'b1;
        z <= 1'b0; // Fix: Ensure z is reset properly
    end else begin
        // Transition to the next state
        state <= next_state;
    end
end

// State Transition Logic
always @(*) begin
    case (state)
        IDLE: begin
            // During IDLE, wait for reset to be deasserted to start complementing
            if (!areset) begin
                next_state = COMPLEMENT;
            end else begin
                next_state = IDLE;
            end
        end
        COMPLEMENT: begin
            // In COMPLEMENT, stay in the same state unless reset is asserted
            next_state = areset ? IDLE : COMPLEMENT;
        end
        default: next_state = IDLE;
    endcase
end

// Output Logic and Shift Register Handling
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // During reset, output is 0
        z <= 1'b0;
    end else if (state == COMPLEMENT) begin
        // Fix: Shift in the new input bit and calculate 2's complement
        {carry, shift_reg} = {carry, ~x} + carry;
        shift_reg = {shift_reg[6:0], x}; // Shift in the new bit
        z <= shift_reg[0]; // Fix: Output the LSB of the complement at the right time
    end else begin
        z <= 1'b0;
    end
end

endmodule