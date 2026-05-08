module TopModule (
    input clk,
    input areset,
    input x,
    output reg z
);

// Step 1: Define states for the state machine
parameter IDLE = 1'b0, COMPLEMENT = 1'b1;

// Step 2: Declare necessary registers
reg state, next_state;
reg complement, carry;

// Step 3: State Machine Initialization and Reset Logic
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // On reset, initialize the state to IDLE and set complement and carry
        state <= IDLE;
        complement <= 1'b0;
        carry <= 1'b1;
    end else begin
        // Transition to the next state
        state <= next_state;
    end
end

// Step 4: State Transition Logic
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

// Step 5: Output Logic
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // During reset, output is 0
        z <= 1'b0;
    end else if (state == COMPLEMENT) begin
        // Calculate 2's complement for the given input bit
        {carry, complement} = ~x + carry;
        z <= complement;
    end else begin
        z <= 1'b0;
    end
end

endmodule