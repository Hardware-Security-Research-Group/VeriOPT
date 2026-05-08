module TopModule (
    input clk,
    input areset,
    input x,
    output reg z
);

// Step 2: Define state parameters for the Moore state machine
parameter IDLE = 2'b00, COMPLEMENT = 2'b01, DONE = 2'b10;

// Step 3: Register Declarations
reg [1:0] state, next_state; // Current and next state registers
reg carry; // Carry bit for the 2's complement operation

// Step 4: State Transition Logic
always @(posedge clk or negedge areset) begin
    if (!areset)
        state <= IDLE; // On reset, move to IDLE state
    else
        state <= next_state; // Otherwise, update state to next_state
end

// Step 5: Next State Logic
always @(*) begin
    case (state)
        IDLE: begin
            if (x) 
                next_state = COMPLEMENT; // If input x is high, start complementing
            else
                next_state = IDLE; // Stay in IDLE if x is low
        end

        COMPLEMENT: begin
            next_state = DONE; // Move to DONE after complement operation
        end

        DONE: begin
            if (!x)
                next_state = IDLE; // Return to IDLE if x is low
            else
                next_state = DONE; // Stay in DONE if x is high
        end

        default: next_state = IDLE; // Default to IDLE state
    endcase
end

// Step 6: Output Logic and Carry Calculation
always @(posedge clk or negedge areset) begin
    if (!areset) begin
        z <= 0; // Reset output z
        carry <= 1; // Initialize carry to 1 for 2's complement
    end else begin
        case (state)
            COMPLEMENT: begin
                z <= ~x + carry; // Calculate 2's complement bit
                carry <= x ? carry : 1; // Update carry for next bit
            end
            default: z <= 0; // Output default to 0 in other states
        endcase
    end
end

endmodule